"""Orchestrator - wires Agent A -> Agent B -> Agent C.

Automatic repair loop per bug pair (iterative repair):

  tb_guard.verify()                    # Layer 1 anti-cheat
  Agent A  -> suspects (from the current code)
  round 1 (max max_iters iterations, Agent A top-10), then if all fail
  round 2 / escalation (max max_iters iterations, all code lines):
      Agent B  -> candidate (Fixer, replay cache enabled)
      tb_guard.verify()                # anti-cheat after B
      Agent C  -> validate(candidate, tb, ref) -> status + mismatches + divergence
      score(candidate) < score(best) -> accept (best/current = candidate)
      score >= score(best)           -> ROLLBACK (candidate rejected, recorded
                                        in `history` then sent to Agent B
                                        on the next iteration)
      PASS -> exit the loop
  tb_guard.verify()                    # final verification (also for PASS)

Hard limits (env): ORCH_MAX_ITERS (5, per round), ORCH_MAX_SECONDS (900, total),
ORCH_MAX_API_CALLS (15, total). ORCH_ESCALATE=0 disables round 2.
ORCH_USE_LOCALIZER=0 (phase 9): Agent A is not used, every code line becomes a
suspect line in line-number order, one round.

Each pair is recorded in `results/orch_<key>.json`; every iteration's candidate
and log are stored in `work/orch/<key>/`.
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

# Consecutive AI service failures (other than timeouts) before the pair is stopped.
# The goal is to keep a dead service from being recorded as a model failure.
MAX_INFRA_STREAK = 3


# ---------------------------------------------------------------------------
# Rollback score
# ---------------------------------------------------------------------------


def score_result(v) -> tuple:
    """Validation result score; smaller is better.

    Priority: (0) PASS -> (1) FAIL with a mismatch count -> (2) compile
    failure / not measurable. Tie-break within the same class: later
    divergence is better (hence -first_divergence).
    """
    if v.status == "PASS":
        return (0, 0, 0)
    if v.mismatches is not None:
        return (1, int(v.mismatches), -(v.first_divergence or 0))
    return (2, 0, -(v.first_divergence or 0))


# ---------------------------------------------------------------------------
# Iteration records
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
    suspects: List[int] = field(default_factory=list)  # Agent A suspect lines (ranked)
    round: int = 1  # 1 = Agent A top-10, 2 = escalation (all code lines)


def describe_attempt(before: str, after: Optional[str], v=None, error: Optional[str] = None, max_lines: int = 4) -> str:
    """Summary of one rejected attempt, to be sent back to Agent B.

    It contains only what the system already knows without the answer key: the
    lines the model changed and the simulation result (or the rejection reason).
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
    """verify(); if no snapshot exists yet, create it first and verify again."""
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
            "pass_round": None,  # round where PASS was reached; 1 = purely Agent A top-10
            "infra_errors": 0,
            "use_localizer": self.use_localizer,
        }
        payload.update(extra)
        return self._record(key, payload)

    def _tokens_of(self, r) -> dict:
        # token usage is read optionally from the results/fix_<key>.json record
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

        # --- Layer 1: testbench verification before the pipeline ------------
        tampered = self.tb_checker()
        if tampered:
            log(f"[anti-cheat] testbench changed BEFORE the pipeline: {tampered}")
            return self._finish(key, "TAMPERED", "; ".join(tampered), iterations, api_calls, rollbacks, 0.0, {"_tokens": tokens})

        # --- baseline: validate the buggy code (score reference, no API) -----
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
        # Attempts rejected on the current `best_text`. Sent to Agent B so the
        # next iteration does not repeat the same answer (and so the prompt
        # differs -> the replay cache does not replay failed answers). Cleared
        # whenever a new candidate is accepted.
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
                log("[limit] time is up")
                return self._finish(key, "LIMIT", "max_seconds", iterations, api_calls, rollbacks, time.time() - t0, extra())
            if api_calls >= self.max_api_calls:
                log("[limit] API calls exhausted")
                return self._finish(key, "LIMIT", "max_api_calls", iterations, api_calls, rollbacks, time.time() - t0, extra())

            # --- Escalation: round 1 ended without PASS -> widen the list -----
            if i == self.max_iters + 1:
                top = {s.line for s in self.localizer.localize_text(best_text)}
                if not {s.line for s in self.localizer.localize_wide(best_text)} - top:
                    log("[escalation] top-10 already covers all code lines, nothing to widen")
                    break
                round_no = 2
                log(f"[escalation] {self.max_iters} iterations failed -> round 2 with all code lines")

            # --- Agent A: localize the current code ---------------------------
            if not self.use_localizer:
                cur_suspects = body_code_lines(best_text)
            elif round_no > 1:
                cur_suspects = self.localizer.localize_wide(best_text)
            elif suspects is not None and i == 1:
                cur_suspects = suspects
            else:
                cur_suspects = self.localizer.localize_text(best_text)
            ranked = [s.line if hasattr(s, "line") else int(s) for s in (cur_suspects or [])]
            source = "Agent A suspects" if self.use_localizer else "all code lines (without Agent A)"
            log(f"[iter {i}] {source}: {ranked[:8]}" + (f" ... ({len(ranked)} lines)" if len(ranked) > 8 else ""))

            # --- Agent B: repair ---------------------------------------------
            rec = IterRecord(iter=i, suspects=ranked, round=round_no)
            call_start = time.time()
            # One fix() may call the model 1 + max_retries times. Retries are
            # capped by the remaining quota so the call limit is truly hard.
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
                # No answer to grade. Do not add it to history: the error
                # message is useless to the model and would change the cache key.
                # A timeout does not count as a dead service; it is bounded by
                # max_seconds.
                infra_errors += 1
                if not r.timed_out:
                    infra_streak += 1
                iterations.append(rec)
                if infra_streak >= MAX_INFRA_STREAK:
                    log(f"[limit] AI service failed {infra_streak}x in a row: {r.error}")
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

            # --- anti-cheat: make sure the testbench did not change after B ---
            tampered = self.tb_checker()
            if tampered:
                rec.error = "testbench changed mid-run"
                iterations.append(rec)
                log(f"[anti-cheat] testbench changed: {tampered}")
                return self._finish(key, "TAMPERED", "; ".join(tampered), iterations, api_calls, rollbacks, time.time() - t0, {**extra(), "_best": None})

            # --- Agent C: validation -----------------------------------------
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
                log(f"[iter {i}] ACCEPTED -> new candidate (score {sc})")
                if v.status == "PASS":
                    iterations.append(rec)
                    break
            else:
                rollbacks += 1
                history.append(describe_attempt(best_text, r.candidate, v))
                log(f"[iter {i}] ROLLBACK -> candidate rejected (score {sc} >= best {best_score}), keeping the best snapshot")
            iterations.append(rec)

        # --- final verification (also for PASS) ------------------------------
        tampered = self.tb_checker()
        if tampered:
            log(f"[anti-cheat] testbench changed at the end of the pipeline: {tampered}")
            return self._finish(key, "TAMPERED", "; ".join(tampered), iterations, api_calls, rollbacks, time.time() - t0, extra())
        if best_score[0] == 0:
            log(f"[iter {i}] PASS -> done")
            return self._finish(key, "PASS", "ok", iterations, api_calls, rollbacks, time.time() - t0, {**extra(), "pass_round": round_no})
        return self._finish(key, "FAIL", "max_iters", iterations, api_calls, rollbacks, time.time() - t0, extra())


if __name__ == "__main__":
    import sys
    print("src/orchestrator.py - used via scripts/run_pipeline.py", file=sys.stderr)