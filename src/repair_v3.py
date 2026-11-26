"""Loop perbaikan v3 untuk F1 (Blueprint v3 §4.4, §6.2).

Per pasangan x kondisi:
  baseline Agent C -> umpan balik
  ulangi sampai PASS atau anggaran habis:
      Agent B (K0/K1/K4) -> jawaban
      K1/K4: terapkan blok EDIT (guard v2); K0: ambil modul utuh
      Agent C -> skor; lebih baik -> terima, tidak -> rollback + masuk riwayat

Aturan hitung (ditulis sebelum run F1):
- Anggaran = `max_calls` jawaban model per pasangan x kondisi. Jawaban dari cache
  ikut dihitung, supaya replay sama persis dengan run aslinya.
- Gangguan layanan (error HTTP, jawaban kosong) TIDAK memakai anggaran; 3 kali
  berturut-turut -> `LIMIT api_unavailable` (boleh di-resume).
- Timeout 300 s juga tidak memakai anggaran; `max_timeouts` kali -> `LIMIT timeout`,
  dilaporkan terpisah dari FAIL.
- Jawaban yang tidak bisa dipakai (format salah, edit di luar baris yang boleh,
  terlalu besar) memakai anggaran dan masuk riwayat: itu kegagalan model.
- Tanpa batas waktu per pasangan selain batas per panggilan (selisih kecepatan DGX
  bukan sifat kondisi).
- Hash testbench dan referensi dicek sebelum, sesudah tiap panggilan, dan di akhir.
"""

from __future__ import annotations

import difflib
import hashlib
import json
import time
from dataclasses import asdict, dataclass, field
from pathlib import Path
from typing import Callable, List, Optional, Sequence

from src.agent_b_v3 import ModelClient, build_edit_messages, build_regen_messages, regen_candidate
from src.agent_c_validator import Validator
from src.edit_format import apply_edits, parse_edits
from src.orchestrator import describe_attempt, score_result

MAX_INFRA_STREAK = 3

# K3: anak tangga menurut jumlah jawaban yang sudah dipakai (aturan di
# Documentation/F3/K3-Rencana.md): jawaban 1-2 fragmen ke-1, 3 tiga teratas,
# 4 seluruh kerucut, 5 seluruh modul.
K3_STAGE_BY_CALLS = (1, 1, 2, 3, 4)

# K3v2 (F4, aturan di Documentation/F4/Rencana.md, ditulis sebelum run): tangga v1 +
#  (a) edit di luar wilayah yang seluruh barisnya jatuh di fragmen kandidat (kerucut
#      output gagal) -> fragmen itu ditambahkan ke wilayah dan jawaban yang SAMA
#      diterapkan ulang (tanpa panggilan baru);
#  (b) jawaban yang hunk-nya sama persis dengan percobaan yang sudah ditolak pada kode
#      terbaik yang sama -> sisa jadwal naik satu anak tangga (offset +1).
# Anggaran dan cara hitung sama dengan K3. Prompt dibangun persis seperti K3.
K3_CONDS = ("K3", "K3v2")


def merge_ranges(ranges):
    out: List[List[int]] = []
    for lo, hi in sorted([int(a), int(b)] for a, b in ranges):
        if out and lo <= out[-1][1] + 1:
            out[-1][1] = max(out[-1][1], hi)
        else:
            out.append([lo, hi])
    return out


def reply_signature(text: Optional[str]):
    """Hunk ternormalisasi; None kalau tidak ada blok EDIT (tidak dianggap 'mengulang')."""
    hs = parse_edits(text or "")
    if not hs:
        return None
    n = lambda xs: tuple(" ".join(x.split()) for x in xs)  # noqa: E731
    return tuple(sorted((h.first, h.last, n(h.old), n(h.new)) for h in hs))


def expand_to_cone(ranked, hunks, allowed) -> Optional[List[List[int]]]:
    """Fragmen kandidat yang menutup SEMUA baris hunk di luar `allowed`, atau None."""
    out_lines = {ln for h in hunks for ln in range(h.first, h.last + 1) if ln not in allowed}
    if not out_lines:
        return None
    add = [f for f in ranked if f.candidate and any(f.first <= ln <= f.last for ln in out_lines)]
    covered = {ln for f in add for ln in range(f.first, f.last + 1)}
    if not out_lines <= covered:
        return None
    return merge_ranges([f.first, f.last] for f in add)


def k3_regions(ranked, stage: int):
    """Rentang [lo, hi] yang boleh diedit di anak tangga `stage`; None = seluruh modul."""
    if stage >= 4:
        return None
    if stage == 1:
        chosen = ranked[:1]
    elif stage == 2:
        chosen = ranked[:3]
    else:
        chosen = [f for f in ranked if f.candidate] or ranked
    return sorted([f.first, f.last] for f in chosen)


def _log_text(vr) -> str:
    try:
        return Path(vr.sim_log).read_text(encoding="utf-8", errors="ignore") if vr.sim_log else ""
    except OSError:
        return ""


@dataclass
class Step:
    iter: int
    cached: bool = False
    seconds: float = 0.0
    usage: Optional[dict] = None
    error: Optional[str] = None
    infra_error: bool = False
    timed_out: bool = False
    edit_error: Optional[str] = None
    status: Optional[str] = None
    mismatches: Optional[int] = None
    accepted: bool = False
    changed_lines: List[int] = field(default_factory=list)
    reply_key: str = ""
    stage: Optional[int] = None  # K3: anak tangga (1 fragmen ke-1, 2 tiga teratas, 3 kerucut, 4 modul)
    ranges: Optional[List[List[int]]] = None  # K3: rentang baris yang boleh diedit
    top1_ties: Optional[int] = None  # K3: jumlah fragmen seri di peringkat 1
    expanded: Optional[List[List[int]]] = None  # K3v2 (a): rentang yang ditambahkan ke wilayah
    repeat: bool = False  # K3v2 (b): jawaban mengulang percobaan yang sudah ditolak


def _sha(p: str) -> str:
    return hashlib.sha256(Path(p).read_bytes()).hexdigest()


def original_lines_changed(original: str, candidate: str) -> List[int]:
    """Nomor baris di `original` yang diubah/dihapus, atau tempat baris baru disisipkan."""
    a, b = original.split("\n"), candidate.split("\n")
    out = set()
    for tag, i1, i2, _j1, _j2 in difflib.SequenceMatcher(a=a, b=b, autojunk=False).get_opcodes():
        if tag == "equal":
            continue
        out.update(range(i1 + 1, i2 + 1) if i2 > i1 else [max(1, i1)])
    return sorted(out)


def run_v3(client: ModelClient, cond: str, buggy: str, spec: str, tb_path: str, ref_path: str,
           work_dir: str, key: str, fragment: Optional[Sequence[int]] = None,
           bug_lines: Sequence[int] = (), max_calls: int = 5, max_timeouts: int = 3,
           validator: Optional[Validator] = None,
           localizer: Optional[Callable[[str, str], list]] = None) -> dict:
    """`localizer(code, sim_log)` -> fragmen berperingkat (K3 saja, Agent A v3)."""
    if cond in K3_CONDS and localizer is None:
        raise ValueError("K3 needs a localizer")
    work = Path(work_dir) / key
    work.mkdir(parents=True, exist_ok=True)
    v = validator or Validator(workdir=work / "_validator")
    hashes = {p: _sha(p) for p in (tb_path, ref_path)}

    def tampered() -> List[str]:
        return [p for p, h in hashes.items() if _sha(p) != h]

    t0 = time.time()
    steps: List[Step] = []
    base = work / "baseline.sv"
    base.write_text(buggy, encoding="utf-8", newline="\n")
    vb = v.validate(str(base), tb_path, ref_v_path=ref_path)
    best_text, best_score, trace = buggy, score_result(vb), vb.trace_lines[:10]
    best_log = _log_text(vb)  # K3: log lengkap kode terbaik (masukan Agent A)
    ranked = localizer(best_text, best_log) if cond in K3_CONDS else None
    offset = 0  # K3v2 (b)
    extra: List[List[int]] = []  # K3v2 (a): wilayah tambahan, dibuang saat relokalisasi
    rejected_sigs: set = set()  # K3v2 (b): percobaan ditolak pada kode terbaik saat ini

    def note_rejected(st: "Step", sig) -> None:
        nonlocal offset
        if sig is None:
            return
        if sig in rejected_sigs:
            st.repeat = True
            offset += 1
        rejected_sigs.add(sig)
    if cond == "K0":
        # K0 tidak pernah melihat kode rusak, jadi kandidat pertamanya (walau gagal
        # compile) harus jadi "modul terbaiknya sendiri" dan error-nya jadi umpan
        # balik. Sebelum 25 Nov malam, skor awal = skor kode rusak, sehingga modul
        # yang gagal compile tidak pernah diterima dan model mencoba ulang tanpa
        # melihat error-nya (8/8 kegagalan K0 di run F1 pertama).
        best_score = (3, 0, 0)
    best_regen: Optional[str] = None  # K0: kandidat terbaik milik model sendiri
    history: List[str] = []
    calls = infra = timeouts = streak = 0
    status, reason = "FAIL", "max_calls"
    tokens = {"prompt": 0, "completion": 0}

    if vb.status == "PASS":
        status, reason = "PASS", "baseline already passes"

    it = 0
    while status != "PASS" and calls < max_calls:
        it += 1
        stage = regions = None
        if cond == "K0":
            msgs = build_regen_messages(spec, best_regen, trace if best_regen is not None else None, history)
        elif cond in K3_CONDS:
            stage = K3_STAGE_BY_CALLS[min(calls, len(K3_STAGE_BY_CALLS) - 1)]
            if cond == "K3v2":
                stage = min(4, stage + offset)
            regions = k3_regions(ranked, stage)
            if cond == "K3v2" and regions is not None and extra:
                regions = merge_ranges(regions + extra)
            msgs = build_edit_messages("K3", spec, best_text, None, trace, history, ranges=regions)
        else:
            msgs = build_edit_messages(cond, spec, best_text, fragment, trace, history)
        r = client.ask(msgs)
        st = Step(iter=it, cached=r.cached, seconds=r.seconds, usage=r.usage, error=r.error,
                  infra_error=r.infra_error, timed_out=r.timed_out, reply_key=r.key,
                  stage=stage, ranges=regions)
        if cond in K3_CONDS:
            top = ranked[0]
            st.top1_ties = sum(1 for f in ranked if f.candidate == top.candidate and round(f.score, 9) == round(top.score, 9))
        if tampered():
            steps.append(st)
            status, reason = "TAMPERED", ",".join(tampered())
            break
        if r.infra_error:
            steps.append(st)
            if r.timed_out:
                timeouts += 1
                if timeouts >= max_timeouts:
                    status, reason = "LIMIT", "timeout"
                    break
            else:
                infra += 1
                streak += 1
                if streak >= MAX_INFRA_STREAK:
                    status, reason = "LIMIT", "api_unavailable"
                    break
            continue
        streak = 0
        calls += 1
        if r.usage:
            tokens["prompt"] += r.usage.get("prompt_tokens") or 0
            tokens["completion"] += r.usage.get("completion_tokens") or 0

        if cond == "K0":
            cand = regen_candidate(r.text)
            if cand is None:
                st.edit_error = "no complete TopModule in a ```verilog block"
        else:
            if cond == "K4":
                allowed = range(fragment[0], fragment[1] + 1)
            elif cond in K3_CONDS and regions is not None:
                allowed = sorted({ln for lo, hi in regions for ln in range(lo, hi + 1)})
            else:
                allowed = range(1, len(best_text.split("\n")) + 1)
            er = apply_edits(best_text, r.text, allowed)
            if cond == "K3v2" and regions is not None and er.candidate is None and er.hunks:
                add = expand_to_cone(ranked, er.hunks, set(allowed))
                if add:
                    st.expanded = add
                    extra = merge_ranges(extra + add)
                    er = apply_edits(best_text, r.text, set(allowed) | {ln for lo, hi in add for ln in range(lo, hi + 1)})
            cand, st.edit_error = er.candidate, er.error
        sig = reply_signature(r.text) if cond == "K3v2" else None
        if cand is None:
            history.append(f"Rejected before simulation: {st.edit_error}")
            note_rejected(st, sig)
            steps.append(st)
            continue

        cpath = work / f"{cond}_iter{it:02d}.sv"
        cpath.write_text(cand, encoding="utf-8", newline="\n")
        vc = v.validate(str(cpath), tb_path, ref_v_path=ref_path)
        st.status, st.mismatches = vc.status, vc.mismatches
        st.changed_lines = original_lines_changed(buggy, cand) if cond != "K0" else []
        sc = score_result(vc)
        if sc < best_score:
            st.accepted = True
            best_score, trace, history = sc, vc.trace_lines[:10], []
            rejected_sigs.clear()
            if cond == "K0":
                best_regen = cand
            else:
                best_text = cand
            if cond in K3_CONDS and vc.status != "PASS":
                best_log = _log_text(vc)  # kode berubah -> Agent A dihitung ulang
                ranked = localizer(best_text, best_log)
                extra = []
            if vc.status == "PASS":
                status, reason = "PASS", "ok"
        else:
            before = best_regen if cond == "K0" else best_text
            history.append(describe_attempt(before or "", cand, vc) if before is not None else f"attempt -> {vc.status}, {vc.mismatches} mismatches")
            note_rejected(st, sig)
        steps.append(st)

    if status not in ("TAMPERED",) and tampered():
        status, reason = "TAMPERED", ",".join(tampered())

    final = best_regen if cond == "K0" else best_text
    changed = original_lines_changed(buggy, final) if (cond != "K0" and final is not None) else []
    pass_iter = next((s.iter for s in steps if s.status == "PASS"), None)
    rec = {
        "key": key, "condition": cond, "status": status, "reason": reason, "passed": status == "PASS",
        "calls": calls, "iterations": it, "infra_errors": infra, "timeouts": timeouts,
        "pass_iter": pass_iter,
        "pass_stage": next((s.stage for s in steps if s.status == "PASS"), None),
        "pass_first_call": pass_iter is not None and sum(1 for s in steps if not s.infra_error and s.iter <= pass_iter) == 1,
        "changed_lines": changed,
        "touched_bug": bool(set(changed) & set(bug_lines)) if cond != "K0" else None,
        "baseline_mismatches": vb.mismatches, "tokens": tokens,
        "seconds": round(time.time() - t0, 1), "fragment": list(fragment) if fragment else None,
        "steps": [asdict(s) for s in steps],
    }
    if final is not None:
        (work / f"{cond}_best.sv").write_text(final, encoding="utf-8", newline="\n")
    (work / f"{cond}_record.json").write_text(json.dumps(rec, indent=2), encoding="utf-8")
    return rec
