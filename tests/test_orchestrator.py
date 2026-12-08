"""Orchestrator regression (no API: Fixer/Validator stubbed or the API faked).

Moved from `scripts/test_orchestrator.py` (5 Nov 2026) so it also runs under
`python -m pytest tests -q`, plus regressions for the bugs found
during the audit before GATE 2:

  - the replay cache made iterations 2..N repeat the exact same answer
    (identical prompt -> identical cache key -> 0 new calls)
  - ref_path=None was sent as the string "None" to Agent C
  - PASS exited without a final testbench verification
"""

from __future__ import annotations

import sys
from pathlib import Path

import pytest

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT))

from src.agent_b_fixer import Fixer, FixResult  # noqa: E402
from src.agent_c_validator import ValidationResult  # noqa: E402
from src.orchestrator import Orchestrator, score_result  # noqa: E402

BUGGY = "module m;\n  assign y = a & b;\nendmodule\n"


class StubFixer:
    """Returns a FixResult following the per-call script; records the arguments."""

    def __init__(self, script):
        self.script = list(script)
        self.i = 0
        self.calls = []

    def fix(self, code, suspects, spec="", trace_feedback=None, history=None):
        self.calls.append({"code": code, "trace": trace_feedback, "history": list(history or [])})
        item = self.script[min(self.i, len(self.script) - 1)]
        self.i += 1
        return FixResult(**item)


class StubValidator:
    """Call 1 = baseline (validation of the buggy code)."""

    def __init__(self, script):
        self.script = list(script)
        self.i = 0
        self.kwargs = []

    def validate(self, *a, **k):
        self.kwargs.append(k)
        item = self.script[min(self.i, len(self.script) - 1)]
        self.i += 1
        return ValidationResult(**item)


class SeqCheck:
    def __init__(self, seq):
        self.seq = list(seq)
        self.i = 0

    def __call__(self):
        v = self.seq[self.i] if self.i < len(self.seq) else self.seq[-1]
        self.i += 1
        return v


def fail(mm, div=None):
    return {"status": "FAIL", "mismatch": True, "mismatches": mm, "first_divergence": div, "trace_lines": [f"m{mm}"]}


PASS = {"status": "PASS", "mismatch": False, "mismatches": 0, "trace_lines": []}


def mk_orch(tmp_path, fixer=None, validator=None, **kw):
    kw.setdefault("results_dir", str(tmp_path / "results"))
    kw.setdefault("work_dir", str(tmp_path / "work"))
    if fixer is not None:
        kw.setdefault("fixer_factory", lambda: fixer)
    if validator is not None:
        kw.setdefault("validator", validator)
    kw.setdefault("tb_checker", lambda: [])
    kw.setdefault("escalate", False)  # limit & rollback tests use one round
    return Orchestrator(**kw)


def cand(expr):
    return {"candidate": f"module m;\n  assign y = {expr};\nendmodule\n", "guard_ok": True, "changed_lines": [2], "cached": False}


# ---------------------------------------------------------------------------
# Score & rollback
# ---------------------------------------------------------------------------


def test_score_ordering():
    def v(status, mismatches=None, div=None):
        return ValidationResult(status=status, mismatch=status != "PASS", mismatches=mismatches, first_divergence=div)

    assert score_result(v("PASS")) < score_result(v("FAIL", mismatches=3))
    assert score_result(v("FAIL", mismatches=3)) < score_result(v("FAIL", mismatches=10))
    assert score_result(v("FAIL", mismatches=10)) < score_result(v("FAIL"))  # compile error = worst
    assert score_result(v("FAIL", mismatches=5, div=100)) < score_result(v("FAIL", mismatches=5, div=40))


def test_rollback_accept_and_reject(tmp_path):
    fixer = StubFixer([cand("a | b"), cand("a ^ b"), cand("a")])
    val = StubValidator([fail(5, 20), fail(9, 12), fail(2, 45), PASS])
    rec = mk_orch(tmp_path, fixer, val, max_iters=5, max_api_calls=5).run(BUGGY, "tb.sv", ref_path="ref.sv", key="t_roll")
    assert rec["status"] == "PASS"
    flags = [(r["iter"], r["accepted"], r["status"], r["mismatches"]) for r in rec["iterations"]]
    assert flags == [(0, False, "FAIL", 5), (1, False, "FAIL", 9), (2, True, "FAIL", 2), (3, True, "PASS", 0)]
    assert rec["rollbacks"] == 1
    assert rec["api_calls"] == 3


def test_baseline_pass(tmp_path):
    rec = mk_orch(tmp_path, StubFixer([]), StubValidator([PASS]), max_iters=3).run(BUGGY, "tb.sv", key="t_bp")
    assert rec["status"] == "PASS" and rec["reason"] == "baseline already passes"
    assert rec["api_calls"] == 0


# ---------------------------------------------------------------------------
# Hard limits
# ---------------------------------------------------------------------------


def test_hard_limit_iters(tmp_path):
    fixer = StubFixer([{"candidate": None, "error": "model returned the file unchanged (no-op)", "cached": False}])
    rec = mk_orch(tmp_path, fixer, StubValidator([fail(5, 20)]), max_iters=2, max_api_calls=10).run(BUGGY, "tb.sv", key="t_it")
    assert rec["status"] == "FAIL" and rec["reason"] == "max_iters"
    assert len(rec["iterations"]) == 1 + 2
    assert rec["api_calls"] == 2


def test_hard_limit_api(tmp_path):
    rec = mk_orch(tmp_path, StubFixer([cand("a")]), StubValidator([fail(3)]), max_iters=5, max_api_calls=1).run(BUGGY, "tb.sv", key="t_api")
    assert rec["status"] == "LIMIT" and rec["reason"] == "max_api_calls"
    assert rec["api_calls"] == 1


def test_hard_limit_time(tmp_path):
    # -1, not 0: the Windows clock has coarse resolution, so the elapsed time can be exactly 0.
    rec = mk_orch(tmp_path, StubFixer([cand("a")]), StubValidator([fail(3)]), max_iters=5, max_seconds=-1).run(BUGGY, "tb.sv", key="t_time")
    assert rec["status"] == "LIMIT" and rec["reason"] == "max_seconds"


def test_limit_keeps_best_candidate(tmp_path):
    # iter1 is better (accepted), then the quota runs out -> LIMIT still records the best candidate
    rec = mk_orch(tmp_path, StubFixer([cand("a | b")]), StubValidator([fail(9), fail(4)]), max_iters=5, max_api_calls=1).run(BUGGY, "tb.sv", key="t_lb")
    assert rec["status"] == "LIMIT"
    assert rec["best_candidate_path"].endswith("iter01.v")


# ---------------------------------------------------------------------------
# Anti-cheating
# ---------------------------------------------------------------------------


def test_tampered_before_pipeline(tmp_path):
    rec = mk_orch(tmp_path, StubFixer([]), StubValidator([fail(3)]), tb_checker=lambda: ["Prob001_zero_test.sv (modified)"]).run(BUGGY, "tb.sv", key="t_tam")
    assert rec["status"] == "TAMPERED"
    assert rec["api_calls"] == 0


def test_pass_still_runs_final_tb_check(tmp_path):
    # the 1st check (start) & 2nd check (after B) are clean, the final check detects the change
    chk = SeqCheck([[], [], ["Prob001_zero_test.sv (modified)"]])
    rec = mk_orch(tmp_path, StubFixer([cand("a")]), StubValidator([fail(3), PASS]), tb_checker=chk).run(BUGGY, "tb.sv", key="t_fin")
    assert rec["status"] == "TAMPERED"


# ---------------------------------------------------------------------------
# 5 Nov 2026 audit regressions
# ---------------------------------------------------------------------------


def test_ref_path_none_is_not_stringified(tmp_path):
    val = StubValidator([fail(3), PASS])
    mk_orch(tmp_path, StubFixer([cand("a")]), val).run(BUGGY, "tb.sv", ref_path=None, key="t_none")
    assert all(k.get("ref_v_path") is None for k in val.kwargs)


def test_rejected_attempt_is_reported_to_next_iteration(tmp_path):
    fixer = StubFixer([cand("a | b"), cand("a")])
    val = StubValidator([fail(5), fail(9), PASS])
    rec = mk_orch(tmp_path, fixer, val, max_iters=3).run(BUGGY, "tb.sv", key="t_hist")
    assert rec["status"] == "PASS"
    assert fixer.calls[0]["history"] == []
    hist = fixer.calls[1]["history"]
    assert len(hist) == 1 and "a | b" in hist[0] and "9" in hist[0]


def test_rejected_attempt_is_not_replayed_from_cache(tmp_path):
    """Bug before 5 Nov: after a rollback the next iteration's prompt was identical,
    so the replay cache returned the same failed answer without
    calling the model again. Iterations 2..N were wasted."""
    calls = []

    def fake_api(self, messages):
        calls.append(messages)
        return "```verilog\nmodule m;\n  assign y = a | b;\nendmodule\n```"

    fixer = Fixer(results_dir=str(tmp_path / "results"))
    fixer._call_api = fake_api.__get__(fixer)
    val = StubValidator([fail(5)] + [fail(9)] * 10)
    rec = mk_orch(tmp_path, fixer, val, max_iters=3, max_api_calls=10).run(BUGGY, "tb.sv", key="t_cache")
    assert rec["status"] == "FAIL"
    assert len(calls) == 3, f"model was called only {len(calls)}x in 3 iterations"
    assert rec["api_calls"] == 3
    assert all(not it["cached"] for it in rec["iterations"][1:])


def test_suspects_are_recorded_per_iteration(tmp_path):
    rec = mk_orch(tmp_path, StubFixer([cand("a")]), StubValidator([fail(3), PASS])).run(BUGGY, "tb.sv", key="t_sus")
    assert rec["iterations"][1]["suspects"], "Agent A suspect lines must be recorded for phase 8-9 analysis"


# ---------------------------------------------------------------------------
# Phase 7: escalation, call counting, service disruptions
# ---------------------------------------------------------------------------


def test_escalation_widens_suspects_after_round_one(tmp_path):
    fixer = StubFixer([cand("a | b")])
    val = StubValidator([fail(5)] + [fail(9)] * 2 + [PASS])
    rec = mk_orch(tmp_path, fixer, val, max_iters=2, max_api_calls=10, escalate=True).run(BUGGY, "tb.sv", key="t_esc")
    assert rec["status"] == "PASS"
    assert rec["escalated"] is True and rec["pass_round"] == 2
    work = [i for i in rec["iterations"] if not i["baseline"]]
    assert [i["round"] for i in work] == [1, 1, 2]
    assert 1 not in work[0]["suspects"] and 1 in work[2]["suspects"]


def test_pass_in_round_one_is_marked_as_top10_only(tmp_path):
    rec = mk_orch(tmp_path, StubFixer([cand("a")]), StubValidator([fail(5), PASS]), escalate=True).run(BUGGY, "tb.sv", key="t_r1")
    assert rec["pass_round"] == 1 and rec["escalated"] is False


def test_no_escalation_when_top10_already_covers_all_code(tmp_path):
    code = "module m(input a, output y);\n  assign y = a;\nendmodule\n"
    rec = mk_orch(tmp_path, StubFixer([cand("a")]), StubValidator([fail(5)] + [fail(9)] * 9), max_iters=2, max_api_calls=10, escalate=True).run(code, "tb.sv", key="t_noesc")
    assert rec["status"] == "FAIL" and rec["escalated"] is False
    assert len(rec["iterations"]) == 1 + 2


def test_api_limit_is_shared_across_rounds(tmp_path):
    rec = mk_orch(tmp_path, StubFixer([cand("a")]), StubValidator([fail(5)] + [fail(9)] * 10), max_iters=2, max_api_calls=3, escalate=True).run(BUGGY, "tb.sv", key="t_share")
    assert rec["status"] == "LIMIT" and rec["reason"] == "max_api_calls"
    assert rec["api_calls"] == 3


def test_retries_are_counted_as_api_calls(tmp_path):
    item = {**cand("a"), "attempts": 2}
    rec = mk_orch(tmp_path, StubFixer([item]), StubValidator([fail(5), PASS])).run(BUGGY, "tb.sv", key="t_ret")
    assert rec["api_calls"] == 2


def test_real_call_count_never_exceeds_hard_limit(tmp_path):
    """Before phase 7, retries inside fix() were not counted at all."""
    calls = []

    def always_unparseable(self, messages):
        calls.append(1)
        return "sorry, I cannot do that"

    fixer = Fixer(results_dir=str(tmp_path / "results"), max_retries=1)
    fixer._call_api = always_unparseable.__get__(fixer)
    rec = mk_orch(tmp_path, fixer, StubValidator([fail(5)]), max_iters=5, max_api_calls=3).run(BUGGY, "tb.sv", key="t_hard")
    assert len(calls) == 3
    assert rec["api_calls"] == 3


def test_transient_service_error_stays_out_of_history(tmp_path):
    down = {"candidate": None, "error": "opencode run timed out (300s)", "infra_error": True, "attempts": 1}
    fixer = StubFixer([down, cand("a")])
    rec = mk_orch(tmp_path, fixer, StubValidator([fail(5), PASS]), max_iters=3).run(BUGGY, "tb.sv", key="t_blip")
    assert rec["status"] == "PASS" and rec["infra_errors"] == 1
    assert fixer.calls[1]["history"] == []


def test_service_outage_is_not_recorded_as_model_failure(tmp_path):
    down = {"candidate": None, "error": "opencode run returned no text", "infra_error": True, "attempts": 1}
    rec = mk_orch(tmp_path, StubFixer([down]), StubValidator([fail(5)]), max_iters=5, max_api_calls=15).run(BUGGY, "tb.sv", key="t_down")
    assert rec["status"] == "LIMIT" and rec["reason"] == "api_unavailable"
    assert rec["infra_errors"] == 3


def test_repeated_timeouts_do_not_stop_the_batch_as_outage(tmp_path):
    """GATE 2 stress run: 3 timeouts on a hard problem stopped the batch as
    `api_unavailable`, even though the service was still answering other pairs."""
    slow = {"candidate": None, "error": "opencode run timed out (300s)", "infra_error": True, "timed_out": True, "attempts": 1}
    fixer = StubFixer([slow, slow, slow, slow, cand("a")])
    rec = mk_orch(tmp_path, fixer, StubValidator([fail(5), PASS]), max_iters=5, max_api_calls=15).run(BUGGY, "tb.sv", key="t_slow")
    assert rec["status"] == "PASS" and rec["infra_errors"] == 4


def test_fixer_marks_exception_as_infra_error(tmp_path):
    from src.agent_b_fixer import ModelTimeout

    def boom(self, messages):
        raise RuntimeError("opencode run returned no text (rc=1)")

    def slow(self, messages):
        raise ModelTimeout("opencode run timed out (300s)")

    fixer = Fixer(results_dir=str(tmp_path / "results"))
    fixer._call_api = boom.__get__(fixer)
    r = fixer.fix(BUGGY, [2])
    assert r.infra_error is True and r.timed_out is False and r.candidate is None
    fixer._call_api = slow.__get__(fixer)
    r = fixer.fix(BUGGY, [2])
    assert r.infra_error is True and r.timed_out is True
