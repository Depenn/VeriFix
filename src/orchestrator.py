"""Orchestrator - merangkai Agent A -> Agent B -> Agent C.

Loop perbaikan otomatis per pasangan bug (iterative repair):

  tb_guard.verify()                    # Lapis 1 anti-curang
  Agent A  -> suspects (dari kode saat ini)
  iterasi 1..max_iters:
      Agent B  -> kandidat (Fixer, replay cache aktif)
      tb_guard.verify()                # anti-curang setelah B
      Agent C  -> validate(kandidat, tb, ref) -> status + mismatches + divergensi
      score(kandidat) < score(best) -> terima (best/current = kandidat)
      score >= score(best)           -> ROLLBACK (kandidat ditolak)
      PASS -> selesai
  tb_guard.verify()                    # verifikasi akhir

Batas keras (env): ORCH_MAX_ITERS (5), ORCH_MAX_SECONDS (900),
ORCH_MAX_API_CALLS (15).

Setiap pasangan direkam ke `results/orch_<key>.json`; kandidat tiap iterasi
dan log disimpan di `work/orch/<key>/`.
"""

from __future__ import annotations

import json
import os
import time
from dataclasses import asdict, dataclass, field
from pathlib import Path
from typing import Callable, List, Optional

from src.agent_a_localizer import Localizer
from src.agent_b_fixer import Fixer
from src.agent_c_validator import Validator

ROOT = Path(__file__).resolve().parent.parent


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
    ):
        self.results_dir = Path(results_dir)
        self.results_dir.mkdir(parents=True, exist_ok=True)
        self.work_dir = Path(work_dir)
        self.work_dir.mkdir(parents=True, exist_ok=True)
        self.max_iters = int(max_iters if max_iters is not None else os.environ.get("ORCH_MAX_ITERS", "5"))
        self.max_seconds = int(max_seconds if max_seconds is not None else os.environ.get("ORCH_MAX_SECONDS", "900"))
        self.max_api_calls = int(max_api_calls if max_api_calls is not None else os.environ.get("ORCH_MAX_API_CALLS", "15"))
        self.fixer_factory = fixer_factory or (lambda: Fixer(results_dir=str(self.results_dir)))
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
        base_path = pair_dir / "baseline_buggy.v"
        base_path.write_text(buggy, encoding="utf-8")
        vb = self.validator.validate(str(base_path), str(tb_path), ref_v_path=str(ref_path), problem_id=problem_id)
        iterations.append(IterRecord(iter=0, baseline=True, status=vb.status, mismatches=vb.mismatches, first_divergence=vb.first_divergence, candidate_path=str(base_path)))
        log(f"[iter 0 baseline] {vb.status} mismatches={vb.mismatches} div={vb.first_divergence}")
        if vb.status == "PASS":
            return self._finish(key, "PASS", "baseline already passes", iterations, api_calls, rollbacks, time.time() - t0, {"_tokens": tokens, "_best": (buggy, (0, 0, 0), str(base_path), [])})

        best_score = score_result(vb)
        best_text = buggy
        best_path = str(base_path)
        best_changed: List[int] = []
        trace = vb.trace_lines[:10]

        fixer = self.fixer_factory()

        for i in range(1, self.max_iters + 1):
            if time.time() - t0 > self.max_seconds:
                log("[limit] waktu habis")
                return self._finish(key, "LIMIT", "max_seconds", iterations, api_calls, rollbacks, time.time() - t0, {"_tokens": tokens})
            if api_calls >= self.max_api_calls:
                log("[limit] panggilan API habis")
                return self._finish(key, "LIMIT", "max_api_calls", iterations, api_calls, rollbacks, time.time() - t0, {"_tokens": tokens})

            # --- Agent A: lokalisasi kode saat ini ---------------------------
            cur_suspects = suspects if (suspects is not None and i == 1) else self.localizer.localize_text(best_text)
            sus_lines = sorted({s.line if hasattr(s, "line") else int(s) for s in cur_suspects}) if cur_suspects else []
            log(f"[iter {i}] Agent A suspects: {sus_lines[:8]}")

            # --- Agent B: perbaiki -------------------------------------------
            rec = IterRecord(iter=i)
            call_start = time.time()
            r = fixer.fix(best_text, cur_suspects, spec=spec, trace_feedback=trace)
            rec.guard_ok = r.guard_ok
            rec.cached = r.cached
            rec.changed_lines = r.changed_lines or []
            rec.error = r.error
            rec.api_call = not r.cached
            if not r.cached:
                api_calls += 1
                tk = self._tokens_of(r)
                tokens["prompt"] += tk["prompt"]
                tokens["completion"] += tk["completion"]
            log(f"[iter {i}] Agent B guard_ok={r.guard_ok} cached={r.cached} changed={r.changed_lines} attempts={r.attempts} err={r.error} ({round(time.time() - call_start, 1)}s)")

            if not r.candidate or r.error:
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
                return self._finish(key, "TAMPERED", "; ".join(tampered), iterations, api_calls, rollbacks, time.time() - t0, {"_tokens": tokens})

            # --- Agent C: validasi -------------------------------------------
            v = self.validator.validate(str(cand_path), str(tb_path), ref_v_path=str(ref_path), problem_id=problem_id)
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
                log(f"[iter {i}] DITERIMA -> kandidat baru (skor {sc})")
                if v.status == "PASS":
                    iterations.append(rec)
                    log(f"[iter {i}] PASS -> selesai")
                    return self._finish(key, "PASS", "ok", iterations, api_calls, rollbacks, time.time() - t0, {"_tokens": tokens, "_best": (best_text, best_score, best_path, best_changed)})
            else:
                rollbacks += 1
                log(f"[iter {i}] ROLLBACK -> kandidat ditolak (skor {sc} >= best {best_score}), tetap pakai snapshot terbaik")
            iterations.append(rec)

        # --- verifikasi akhir ------------------------------------------------
        tampered = self.tb_checker()
        if tampered:
            return self._finish(key, "TAMPERED", "; ".join(tampered), iterations, api_calls, rollbacks, time.time() - t0, {"_tokens": tokens})
        return self._finish(key, "FAIL", "max_iters", iterations, api_calls, rollbacks, time.time() - t0, {"_tokens": tokens, "_best": (best_text, best_score, best_path, best_changed)})


if __name__ == "__main__":
    import sys
    print("src/orchestrator.py - dipakai via scripts/run_pipeline.py", file=sys.stderr)