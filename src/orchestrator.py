"""Orchestrator - merangkai Agent A -> Agent B -> Agent C.

Loop perbaikan otomatis per pasangan bug (iterative repair):

  tb_guard.verify()                    # Lapis 1 anti-curang
  Agent A  -> suspects (dari kode saat ini)
  ronde 1 (maks max_iters iterasi, top-10 Agent A), lalu kalau gagal semua
  ronde 2 / eskalasi (maks max_iters iterasi, semua baris kode):
      Agent B  -> kandidat (Fixer, replay cache aktif)
      tb_guard.verify()                # anti-curang setelah B
      Agent C  -> validate(kandidat, tb, ref) -> status + mismatches + divergensi
      score(kandidat) < score(best) -> terima (best/current = kandidat)
      score >= score(best)           -> ROLLBACK (kandidat ditolak, dicatat
                                        di `history` lalu dikirim ke Agent B
                                        di iterasi berikutnya)
      PASS -> keluar loop
  tb_guard.verify()                    # verifikasi akhir (juga untuk PASS)

Batas keras (env): ORCH_MAX_ITERS (5, per ronde), ORCH_MAX_SECONDS (900, total),
ORCH_MAX_API_CALLS (15, total). ORCH_ESCALATE=0 mematikan ronde 2.
ORCH_USE_LOCALIZER=0 (fase 9): Agent A tidak dipakai, semua baris kode jadi baris
curiga dengan urutan nomor baris, satu ronde.

Setiap pasangan direkam ke `results/orch_<key>.json`; kandidat tiap iterasi
dan log disimpan di `work/orch/<key>/`.
"""

from __future__ import annotations

import difflib
import json
import os
import time
from dataclasses import asdict, dataclass, field
from pathlib import Path
from typing import Callable, List, Optional

from src.agent_a_localizer import Localizer, body_code_lines
from src.agent_b_fixer import Fixer
from src.agent_c_validator import Validator

ROOT = Path(__file__).resolve().parent.parent

# Gangguan layanan AI berturut-turut (selain timeout) sebelum pasangan dihentikan.
# Tujuannya supaya layanan yang mati tidak tercatat sebagai model yang gagal.
MAX_INFRA_STREAK = 3


# ---------------------------------------------------------------------------
# Skor rollback
# ---------------------------------------------------------------------------


def score_result(v) -> tuple:
    """Skor hasil validasi; semakin kecil semakin baik.

    Prioritas: (0) PASS -> (1) FAIL dengan jumlah mismatch -> (2) gagal
    compile / tak terukur. Tie-break dalam kelas yang sama: divergensi
    lebih lambat lebih baik (maka -first_divergence).
    """
    if v.status == "PASS":
        return (0, 0, 0)
    if v.mismatches is not None:
        return (1, int(v.mismatches), -(v.first_divergence or 0))
    return (2, 0, -(v.first_divergence or 0))


# ---------------------------------------------------------------------------
# Rekaman iterasi
# ---------------------------------------------------------------------------


@dataclass
class IterRecord:
    iter: int
    baseline: bool = False
    guard_ok: bool = False
    cached: bool = False
    changed_lines: List[int] = field(default_factory=list)
    error: Optional[str] = None
    status: Optional[str] = None
    mismatches: Optional[int] = None
    first_divergence: Optional[int] = None
    accepted: bool = False
    api_call: bool = False
    candidate_path: str = ""
    suspects: List[int] = field(default_factory=list)  # baris curiga Agent A (urut peringkat)
    round: int = 1  # 1 = top-10 Agent A, 2 = eskalasi (semua baris kode)


def describe_attempt(before: str, after: Optional[str], v=None, error: Optional[str] = None, max_lines: int = 4) -> str:
    """Ringkasan satu percobaan yang ditolak, untuk dikirim balik ke Agent B.

    Isinya hanya hal yang sudah diketahui sistem tanpa kunci jawaban: baris
    yang diubah model dan hasil simulasi (atau alasan penolakan).
    """
    if after is None:
        return f"Rejected before simulation: {error or 'no candidate'}"
    a, b = before.splitlines(), after.splitlines()
    edits = []
    sm = difflib.SequenceMatcher(a=a, b=b, autojunk=False)
    for tag, i1, i2, j1, j2 in sm.get_opcodes():
        if tag == "equal":
            continue
        old = " / ".join(x.strip() for x in a[i1:i2]) or "(nothing)"
        new = " / ".join(x.strip() for x in b[j1:j2]) or "(deleted)"
        edits.append(f"line {i1 + 1}: `{old}` -> `{new}`")
    shown = "; ".join(edits[:max_lines]) + (" ..." if len(edits) > max_lines else "")
    if v is None:
        res = "not simulated"
    elif v.mismatches is not None:
        res = f"{v.status}, {v.mismatches} mismatches"
    else:
        detail = next((t for t in v.trace_lines if not t.startswith("compile error")), "")
        res = f"{v.status} ({v.reason or 'not measurable'}{': ' + detail if detail else ''})"
    return f"Changed {shown or '(no visible change)'} -> {res}"


def _default_tb_checker() -> List[str]:
    """verify(); kalau snapshot belum ada, buat dulu lalu verifikasi lagi."""
    from tools import tb_guard
    try:
        return tb_guard.verify()
    except RuntimeError:
        tb_guard.snapshot()
        return tb_guard.verify()


class Orchestrator:
    def __init__(
        self,
        results_dir: str = "results",
        work_dir: str = "work/orch",
        max_iters: Optional[int] = None,
        max_seconds: Optional[int] = None,
        max_api_calls: Optional[int] = None,
        fixer_factory: Optional[Callable[[], Fixer]] = None,
        localizer: Optional[Localizer] = None,
        validator: Optional[Validator] = None,
        tb_checker: Optional[Callable[[], List[str]]] = None,
        escalate: Optional[bool] = None,
        use_localizer: Optional[bool] = None,
    ):
        self.results_dir = Path(results_dir)
        self.results_dir.mkdir(parents=True, exist_ok=True)
        self.work_dir = Path(work_dir)
        self.work_dir.mkdir(parents=True, exist_ok=True)
        self.max_iters = int(max_iters if max_iters is not None else os.environ.get("ORCH_MAX_ITERS", "5"))
        self.max_seconds = int(max_seconds if max_seconds is not None else os.environ.get("ORCH_MAX_SECONDS", "900"))
        self.max_api_calls = int(max_api_calls if max_api_calls is not None else os.environ.get("ORCH_MAX_API_CALLS", "15"))
        self.use_localizer = use_localizer if use_localizer is not None else os.environ.get("ORCH_USE_LOCALIZER", "1") != "0"
        self.escalate = self.use_localizer and (escalate if escalate is not None else os.environ.get("ORCH_ESCALATE", "1") != "0")
        self.fixer_factory = fixer_factory or (lambda: Fixer(results_dir=str(self.results_dir), neutral_suspects=not self.use_localizer))
        self.localizer = localizer or Localizer()
        self.validator = validator or Validator(workdir=self.work_dir / "_validator")
        self.tb_checker = tb_checker or _default_tb_checker

    # ------------------------------------------------------------------

    def _record(self, key: str, payload: dict):
        path = self.results_dir / f"orch_{key}.json"
        path.write_text(json.dumps(payload, ensure_ascii=False, indent=2), encoding="utf-8")
        return payload

    def _finish(
        self, key: str, status: str, reason: str, iterations: List[IterRecord],
        api_calls: int, rollbacks: int, elapsed: float, extra: dict,
    ):
        best = extra.pop("_best", None)
        tokens = extra.pop("_tokens", {"prompt": 0, "completion": 0})
        payload = {
            "key": key,
            "status": status,
            "reason": reason,
            "passed": status == "PASS",
            "iterations": [asdict(r) for r in iterations],
            "api_calls": api_calls,
            "rollbacks": rollbacks,
            "elapsed_seconds": round(elapsed, 2),
            "tokens": tokens,
            "best_candidate_path": best[2] if best else "",
            "best_changed_lines": best[3] if best else [],
            "escalated": False,
            "pass_round": None,  # ronde tempat PASS tercapai; 1 = murni top-10 Agent A
            "infra_errors": 0,
            "use_localizer": self.use_localizer,
        }
        payload.update(extra)
        return self._record(key, payload)

    def _tokens_of(self, r) -> dict:
        # token usage dibaca opsional dari rekaman results/fix_<key>.json
        try:
            import src.agent_b_fixer as bf
            if hasattr(r, "cache_key") and r.cache_key:
                p = self.results_dir / f"fix_{r.cache_key}.json"
                if p.exists():
                    u = json.loads(p.read_text(encoding="utf-8")).get("usage") or {}
                    return {"prompt": u.get("prompt_tokens", 0) or 0, "completion": u.get("completion_tokens", 0) or 0}
        except Exception:
            pass
        return {"prompt": 0, "completion": 0}

    # ------------------------------------------------------------------

    def run(
        self,
        buggy: str,
        tb_path: str,
        ref_path: Optional[str] = None,
        spec: str = "",
        suspects: Optional[List] = None,
        problem_id: str = "",
        operator: str = "",
        bug_line: Optional[int] = None,
        key: str = "",
    ) -> dict:
        key = key or (problem_id or "pair") + ("_" + operator if operator else "")
        pair_dir = self.work_dir / key
        pair_dir.mkdir(parents=True, exist_ok=True)
        log_path = pair_dir / "run.log"

        def log(msg: str):
            with log_path.open("a", encoding="utf-8") as f:
                f.write(msg + "\n")
            print(msg, flush=True)

        iterations: List[IterRecord] = []
        api_calls = 0
        rollbacks = 0
        t0 = time.time()
        tokens = {"prompt": 0, "completion": 0}
        trace: List[str] = []

        # --- Lapis 1: verifikasi testbench sebelum pipeline -----------------
        tampered = self.tb_checker()
        if tampered:
            log(f"[anti-cheat] testbench berubah SEBELUM pipeline: {tampered}")
            return self._finish(key, "TAMPERED", "; ".join(tampered), iterations, api_calls, rollbacks, 0.0, {"_tokens": tokens})

        # --- baseline: validasi kode buggy (referensi skor, tanpa API) ------
        ref_arg = str(ref_path) if ref_path else None
        base_path = pair_dir / "baseline_buggy.v"
        base_path.write_text(buggy, encoding="utf-8")
        vb = self.validator.validate(str(base_path), str(tb_path), ref_v_path=ref_arg, problem_id=problem_id)
        iterations.append(IterRecord(iter=0, baseline=True, status=vb.status, mismatches=vb.mismatches, first_divergence=vb.first_divergence, candidate_path=str(base_path)))
        log(f"[iter 0 baseline] {vb.status} mismatches={vb.mismatches} div={vb.first_divergence}")
        if vb.status == "PASS":
            return self._finish(key, "PASS", "baseline already passes", iterations, api_calls, rollbacks, time.time() - t0, {"_tokens": tokens, "_best": (buggy, (0, 0, 0), str(base_path), [])})

        best_score = score_result(vb)
        best_text = buggy
        best_path = str(base_path)
        best_changed: List[int] = []
        trace = vb.trace_lines[:10]
        # Percobaan yang ditolak pada `best_text` saat ini. Dikirim ke Agent B
        # supaya iterasi berikutnya tidak mengulang jawaban yang sama (dan
        # supaya prompt berbeda -> replay cache tidak memutar ulang jawaban
        # gagal). Dikosongkan setiap kali ada kandidat baru yang diterima.
        history: List[str] = []
        round_no = 1
        infra_errors = 0
        infra_streak = 0

        def best():
            return (best_text, best_score, best_path, best_changed)

        def extra():
            return {"_tokens": tokens, "_best": best(), "escalated": round_no > 1, "infra_errors": infra_errors}

        fixer = self.fixer_factory()
        base_retries = getattr(fixer, "max_retries", 0)
        total_iters = self.max_iters * (2 if self.escalate else 1)

        for i in range(1, total_iters + 1):
            if time.time() - t0 > self.max_seconds:
                log("[limit] waktu habis")
                return self._finish(key, "LIMIT", "max_seconds", iterations, api_calls, rollbacks, time.time() - t0, extra())
            if api_calls >= self.max_api_calls:
                log("[limit] panggilan API habis")
                return self._finish(key, "LIMIT", "max_api_calls", iterations, api_calls, rollbacks, time.time() - t0, extra())

            # --- Eskalasi: ronde 1 habis tanpa PASS -> perlebar daftar -------
            if i == self.max_iters + 1:
                top = {s.line for s in self.localizer.localize_text(best_text)}
                if not {s.line for s in self.localizer.localize_wide(best_text)} - top:
                    log("[eskalasi] top-10 sudah mencakup semua baris kode, tidak ada yang bisa diperlebar")
                    break
                round_no = 2
                log(f"[eskalasi] {self.max_iters} iterasi gagal -> ronde 2 dengan semua baris kode")

            # --- Agent A: lokalisasi kode saat ini ---------------------------
            if not self.use_localizer:
                cur_suspects = body_code_lines(best_text)
            elif round_no > 1:
                cur_suspects = self.localizer.localize_wide(best_text)
            elif suspects is not None and i == 1:
                cur_suspects = suspects
            else:
                cur_suspects = self.localizer.localize_text(best_text)
            ranked = [s.line if hasattr(s, "line") else int(s) for s in (cur_suspects or [])]
            source = "Agent A suspects" if self.use_localizer else "semua baris kode (tanpa Agent A)"
            log(f"[iter {i}] {source}: {ranked[:8]}" + (f" ... ({len(ranked)} baris)" if len(ranked) > 8 else ""))

            # --- Agent B: perbaiki -------------------------------------------
            rec = IterRecord(iter=i, suspects=ranked, round=round_no)
            call_start = time.time()
            # Satu fix() bisa memanggil model 1 + max_retries kali. Retry dibatasi
            # sisa kuota supaya batas panggilan benar-benar keras.
            if hasattr(fixer, "max_retries"):
                fixer.max_retries = min(base_retries, max(0, self.max_api_calls - api_calls - 1))
            r = fixer.fix(best_text, cur_suspects, spec=spec, trace_feedback=trace, history=list(history))
            rec.guard_ok = r.guard_ok
            rec.cached = r.cached
            rec.changed_lines = r.changed_lines or []
            rec.error = r.error
            rec.api_call = not r.cached
            if not r.cached:
                api_calls += max(1, r.attempts)
                tk = self._tokens_of(r)
                tokens["prompt"] += tk["prompt"]
                tokens["completion"] += tk["completion"]
            log(f"[iter {i}] Agent B guard_ok={r.guard_ok} cached={r.cached} changed={r.changed_lines} attempts={r.attempts} err={r.error} ({round(time.time() - call_start, 1)}s)")

            if r.infra_error:
                # Tidak ada jawaban untuk dinilai. Jangan masuk riwayat: pesan
                # error tidak berguna bagi model dan akan mengubah kunci cache.
                # Timeout tidak dihitung sebagai layanan mati; yang membatasinya
                # adalah max_seconds.
                infra_errors += 1
                if not r.timed_out:
                    infra_streak += 1
                iterations.append(rec)
                if infra_streak >= MAX_INFRA_STREAK:
                    log(f"[limit] layanan AI gagal {infra_streak}x berturut-turut: {r.error}")
                    return self._finish(key, "LIMIT", "api_unavailable", iterations, api_calls, rollbacks, time.time() - t0, extra())
                continue
            infra_streak = 0

            if not r.candidate or r.error or not r.guard_ok:
                history.append(describe_attempt(best_text, None, error=r.error))
                iterations.append(rec)
                continue

            cand_path = pair_dir / f"iter{i:02d}.v"
            cand_path.write_text(r.candidate, encoding="utf-8")
            rec.candidate_path = str(cand_path)

            # --- anti-curang: pastikan testbench tak berubah setelah B -------
            tampered = self.tb_checker()
            if tampered:
                rec.error = "testbench changed mid-run"
                iterations.append(rec)
                log(f"[anti-cheat] testbench berubah: {tampered}")
                return self._finish(key, "TAMPERED", "; ".join(tampered), iterations, api_calls, rollbacks, time.time() - t0, {**extra(), "_best": None})

            # --- Agent C: validasi -------------------------------------------
            v = self.validator.validate(str(cand_path), str(tb_path), ref_v_path=ref_arg, problem_id=problem_id)
            rec.status = v.status
            rec.mismatches = v.mismatches
            rec.first_divergence = v.first_divergence
            tail = " ".join(v.trace_lines[:2])
            log(f"[iter {i}] Agent C {v.status} mismatches={v.mismatches} div={v.first_divergence} :: {tail}")

            sc = score_result(v)
            if sc < best_score:
                rec.accepted = True
                best_score = sc
                best_text = r.candidate
                best_path = str(cand_path)
                best_changed = r.changed_lines or []
                trace = v.trace_lines[:10]
                history = []
                log(f"[iter {i}] DITERIMA -> kandidat baru (skor {sc})")
                if v.status == "PASS":
                    iterations.append(rec)
                    break
            else:
                rollbacks += 1
                history.append(describe_attempt(best_text, r.candidate, v))
                log(f"[iter {i}] ROLLBACK -> kandidat ditolak (skor {sc} >= best {best_score}), tetap pakai snapshot terbaik")
            iterations.append(rec)

        # --- verifikasi akhir (juga untuk PASS) ------------------------------
        tampered = self.tb_checker()
        if tampered:
            log(f"[anti-cheat] testbench berubah di akhir pipeline: {tampered}")
            return self._finish(key, "TAMPERED", "; ".join(tampered), iterations, api_calls, rollbacks, time.time() - t0, extra())
        if best_score[0] == 0:
            log(f"[iter {i}] PASS -> selesai")
            return self._finish(key, "PASS", "ok", iterations, api_calls, rollbacks, time.time() - t0, {**extra(), "pass_round": round_no})
        return self._finish(key, "FAIL", "max_iters", iterations, api_calls, rollbacks, time.time() - t0, extra())


if __name__ == "__main__":
    import sys
    print("src/orchestrator.py - dipakai via scripts/run_pipeline.py", file=sys.stderr)