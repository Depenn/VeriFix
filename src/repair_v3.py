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
from typing import List, Optional, Sequence

from src.agent_b_v3 import ModelClient, build_edit_messages, build_regen_messages, regen_candidate
from src.agent_c_validator import Validator
from src.edit_format import apply_edits
from src.orchestrator import describe_attempt, score_result

MAX_INFRA_STREAK = 3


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
           validator: Optional[Validator] = None) -> dict:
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
        if cond == "K0":
            msgs = build_regen_messages(spec, best_regen, trace if best_regen is not None else None, history)
        else:
            msgs = build_edit_messages(cond, spec, best_text, fragment, trace, history)
        r = client.ask(msgs)
        st = Step(iter=it, cached=r.cached, seconds=r.seconds, usage=r.usage, error=r.error,
                  infra_error=r.infra_error, timed_out=r.timed_out, reply_key=r.key)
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
            allowed = range(fragment[0], fragment[1] + 1) if cond == "K4" else range(1, len(best_text.split("\n")) + 1)
            er = apply_edits(best_text, r.text, allowed)
            cand, st.edit_error = er.candidate, er.error
        if cand is None:
            history.append(f"Rejected before simulation: {st.edit_error}")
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
            if cond == "K0":
                best_regen = cand
            else:
                best_text = cand
            if vc.status == "PASS":
                status, reason = "PASS", "ok"
        else:
            before = best_regen if cond == "K0" else best_text
            history.append(describe_attempt(before or "", cand, vc) if before is not None else f"attempt -> {vc.status}, {vc.mismatches} mismatches")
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
