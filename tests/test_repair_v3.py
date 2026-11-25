"""Loop perbaikan v3 (src/repair_v3.py) dengan model palsu dan simulator sungguhan."""

import json
import shutil
from pathlib import Path

import pytest

from scripts.run_f1 import load_case
from src.agent_b_v3 import Reply
from src.edit_format import format_edit
from src.repair_v3 import original_lines_changed, run_v3

ROOT = Path(__file__).resolve().parent.parent
PAIR = "Prob012_xnorgate__logic_invert__L8"
pytestmark = pytest.mark.skipif(shutil.which("iverilog") is None and not Path(r"C:\msys64\ucrt64\bin\iverilog.exe").exists(), reason="iverilog tidak ada")

FIX = format_edit(8, 8, ["  assign out = ~(~(a^b));"], ["  assign out = ~(a^b);"])
WRONG = format_edit(8, 8, ["  assign out = ~(~(a^b));"], ["  assign out = a^b;"])  # sama buruknya -> rollback


class FakeClient:
    def __init__(self, replies):
        self.replies = list(replies)
        self.seen = []

    def ask(self, messages):
        self.seen.append(messages)
        r = self.replies.pop(0)
        if isinstance(r, Reply):
            return r
        return Reply(r, False, f"k{len(self.seen)}", 1.0, {"prompt_tokens": 10, "completion_tokens": 5})


def run(tmp_path, cond, replies, **kw):
    c = load_case("S", PAIR)
    client = FakeClient(replies)
    rec = run_v3(client, cond, c["buggy"], c["spec"], c["tb"], c["ref"], str(tmp_path), PAIR,
                 fragment=c["fragment"], bug_lines=c["bug_lines"], **kw)
    return rec, client


def test_k4_correct_edit_passes_on_first_call(tmp_path):
    rec, client = run(tmp_path, "K4", [FIX])
    assert rec["status"] == "PASS" and rec["calls"] == 1 and rec["pass_first_call"] and rec["touched_bug"]
    assert rec["tokens"] == {"prompt": 10, "completion": 5}
    assert "inside lines 8-8" in client.seen[0][0]["content"]


def test_wrong_then_rejected_then_fixed(tmp_path):
    outside = format_edit(3, 3, ["  input a,"], ["  input a, // x"])
    rec, client = run(tmp_path, "K4", [WRONG, outside, "no edits here", FIX])
    assert rec["status"] == "PASS" and rec["calls"] == 4 and not rec["pass_first_call"]
    steps = rec["steps"]
    assert steps[0]["status"] == "FAIL" and not steps[0]["accepted"]
    assert "may not be edited" in steps[1]["edit_error"] and "no EDIT block" in steps[2]["edit_error"]
    last_prompt = client.seen[-1][1]["content"]
    assert "Previous attempts" in last_prompt and "a^b" in last_prompt


def test_better_candidate_is_kept_and_edited_further(tmp_path):
    better = format_edit(8, 8, ["  assign out = ~(~(a^b));"], ["  assign out = a&b;"])
    then = format_edit(8, 8, ["  assign out = a&b;"], ["  assign out = ~(a^b);"])
    rec, _ = run(tmp_path, "K4", [better, then])
    assert rec["status"] == "PASS" and rec["steps"][0]["accepted"] and rec["changed_lines"] == [8]


def test_budget_is_counted_in_model_replies(tmp_path):
    rec, _ = run(tmp_path, "K1", [WRONG] * 5, max_calls=3)
    assert rec["status"] == "FAIL" and rec["reason"] == "max_calls" and rec["calls"] == 3


def test_service_errors_do_not_use_the_budget(tmp_path):
    err = Reply(None, False, "e", 0.1, error="503", infra_error=True)
    rec, _ = run(tmp_path, "K1", [err, err, FIX])
    assert rec["status"] == "PASS" and rec["calls"] == 1 and rec["infra_errors"] == 2
    rec, _ = run(tmp_path / "b", "K1", [err, err, err])
    assert rec["status"] == "LIMIT" and rec["reason"] == "api_unavailable" and rec["calls"] == 0


def test_timeouts_end_as_limit_timeout(tmp_path):
    to = Reply(None, False, "t", 300.0, error="timeout", infra_error=True, timed_out=True)
    rec, _ = run(tmp_path, "K1", [to, to, to], max_timeouts=3)
    assert rec["status"] == "LIMIT" and rec["reason"] == "timeout" and rec["calls"] == 0


def test_k0_regenerates_from_spec(tmp_path):
    good = "```verilog\nmodule TopModule(input a, input b, output out);\n  assign out = (a == b);\nendmodule\n```"
    rec, client = run(tmp_path, "K0", ["no code", good])
    assert rec["status"] == "PASS" and rec["calls"] == 2 and rec["touched_bug"] is None
    assert "~(~(a^b))" not in client.seen[0][1]["content"]


def test_k0_sees_its_own_compile_error(tmp_path):
    broken = "```verilog\nmodule TopModule(input a, input b, output out);\n  always @(*) out = (a == b);\nendmodule\n```"
    good = "```verilog\nmodule TopModule(input a, input b, output out);\n  assign out = (a == b);\nendmodule\n```"
    rec, client = run(tmp_path, "K0", [broken, good])
    assert rec["status"] == "PASS" and rec["steps"][0]["accepted"]
    second = client.seen[1][1]["content"]
    assert "Your best previous attempt" in second and "compile error" in second


def _k3(tmp_path, replies):
    from src.agent_a_v3 import localize_v3
    calls = []

    def loc(code, log):
        calls.append(log)
        return localize_v3(code, log, {"ochiai": 1, "distance": 1, "lint": 0})

    c = load_case("S", PAIR)
    client = FakeClient(replies)
    rec = run_v3(client, "K3", c["buggy"], c["spec"], c["tb"], c["ref"], str(tmp_path), PAIR,
                 bug_lines=c["bug_lines"], localizer=loc)
    return rec, client, calls


def test_k3_ladder_stages_follow_the_number_of_replies(tmp_path):
    rec, client, calls = _k3(tmp_path, [WRONG] * 5)
    assert [s["stage"] for s in rec["steps"]] == [1, 1, 2, 3, 4]
    assert rec["steps"][0]["ranges"] == [[8, 8]] and rec["steps"][4]["ranges"] is None
    assert "most likely inside lines 8-8" in client.seen[0][0]["content"]
    assert "may be on any line" in client.seen[4][0]["content"]
    assert "Hint: Output 'out' has 219 mismatches" in calls[0]  # log lengkap, bukan kunci jawaban


def test_k3_region_is_enforced_and_pass_stage_recorded(tmp_path):
    outside = format_edit(3, 3, ["  input a,"], ["  input a, // x"])
    rec, _c, _l = _k3(tmp_path, [outside, FIX])
    assert "may not be edited" in rec["steps"][0]["edit_error"]
    assert rec["status"] == "PASS" and rec["pass_stage"] == 1


def test_k3_relocalizes_after_an_accepted_edit(tmp_path):
    better = format_edit(8, 8, ["  assign out = ~(~(a^b));"], ["  assign out = a&b;"])
    then = format_edit(8, 8, ["  assign out = a&b;"], ["  assign out = ~(a^b);"])
    rec, _c, calls = _k3(tmp_path, [better, then])
    assert rec["status"] == "PASS" and len(calls) == 2 and calls[0] != calls[1]


def test_k1_k4_messages_are_unchanged_by_k3_support():
    from src.agent_b_v3 import build_edit_messages
    a = build_edit_messages("K4", "spec", "x\n", (1, 1), ["t"], ["h"])
    b = build_edit_messages("K4", "spec", "x\n", (1, 1), ["t"], ["h"], ranges=None)
    assert a == b and "the bug is inside lines 1-1" in a[0]["content"]


def test_tampered_testbench_is_detected(tmp_path):
    c = load_case("S", PAIR)
    tb = tmp_path / "tb.sv"
    shutil.copy(c["tb"], tb)

    class Tamper(FakeClient):
        def ask(self, messages):
            tb.write_text(tb.read_text() + "\n// changed\n")
            return super().ask(messages)

    rec = run_v3(Tamper([FIX]), "K4", c["buggy"], c["spec"], str(tb), c["ref"], str(tmp_path / "w"), PAIR,
                 fragment=c["fragment"], bug_lines=c["bug_lines"])
    assert rec["status"] == "TAMPERED"


def test_original_lines_changed():
    a = "x\ny\nz\n"
    assert original_lines_changed(a, "x\nY\nz\n") == [2]
    assert original_lines_changed(a, "x\ny\ny2\nz\n") == [2]
    assert original_lines_changed(a, "x\nz\n") == [2]
