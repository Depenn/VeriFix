"""Agent B regression without the API: line guard, parser, prompt, replay cache.

The unit part was moved from `scripts/test_fixer.py` (5 Nov 2026).
"""

import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT))

from src.agent_b_fixer import Fixer, build_messages, line_guard, parse_code  # noqa: E402

ORIG = """module TopModule (
    input  wire a,
    input  wire b,
    output wire y
);
    assign y = ~(a ^ b);
endmodule
"""


def test_guard_unchanged_file_has_no_changes():
    ok, ch, vi = line_guard(ORIG, ORIG, [6])
    assert ok and ch == [] and vi == []


def test_guard_accepts_suspect_only_edit():
    ok, ch, vi = line_guard(ORIG, ORIG.replace("~(a ^ b)", "a ^ b"), [6])
    assert ok and ch == [6]


def test_guard_rejects_edit_outside_suspects():
    ok, _ch, vi = line_guard(ORIG, ORIG.replace("input  wire b", "input  wire b_bad"), [6])
    assert not ok and 3 in vi


def test_guard_rejects_appended_line():
    bad = ORIG.replace("endmodule", 'initial $display("cheat");\nendmodule')
    ok, _ch, _vi = line_guard(ORIG, bad, [2])
    assert not ok


def test_guard_ignores_fence_whitespace():
    ok, ch, _ = line_guard(ORIG, "\n\n" + ORIG.replace("~(a ^ b)", "a ^ b") + "\n\n", [6])
    assert ok and ch == [6]


# --- structural rules (5 Nov 2026) ------------------------------------------

import json  # noqa: E402

import pytest  # noqa: E402

from src.agent_b_fixer import guard_check  # noqa: E402

DATA = ROOT / "data" / "injected"
PAIRS = sorted(DATA.glob("*.json"))


def _set_line(text, ln, new):
    lines = text.splitlines()
    lines[ln - 1] = new
    return "\n".join(lines) + "\n"


def test_guard_rejects_prob144_statement_stuffing():
    """A real trick from the 5 Nov run: a correct statement was stuffed into suspect line 24
    so that bug line 25 (outside the list) only runs when i==0."""
    d = json.loads((DATA / "Prob144_conwaylife__op_swap__L25.json").read_text(encoding="utf-8"))
    buggy = d["buggy"]
    l24 = buggy.splitlines()[23]
    assert "for (int j=0;j<16;j++) begin" in l24
    stuffed = l24 + " q[i*16+j] <= (q_pad[0] + q_pad[1]) == 3'h3; if (i==0)"
    ok, _ch, viol = line_guard(buggy, _set_line(buggy, 24, stuffed), [22, 11, 16, 23, 24])
    assert not ok and 24 in viol
    _c, _o, structural = guard_check(buggy, _set_line(buggy, 24, stuffed), [24])
    assert any("statement" in r for _, r in structural)


def test_guard_rejects_inserted_line_next_to_suspect():
    cand = ORIG.replace("    assign y = ~(a ^ b);", "    assign y = ~(a ^ b);\n    assign y = a ^ b;")
    ok, _ch, viol = line_guard(ORIG, cand, [6])
    assert not ok and viol
    assert "adds 1 new line" in guard_check(ORIG, cand, [6])[2][0][1]


def test_guard_rejects_deleted_suspect_line():
    cand = ORIG.replace("    assign y = ~(a ^ b);\n", "")
    ok, _ch, viol = line_guard(ORIG, cand, [6])
    assert not ok and 6 in viol


def test_guard_allows_token_edit_with_comment():
    cand = ORIG.replace("~(a ^ b);", "a ^ b;  // fixed: was inverted; now xor")
    ok, ch, _ = line_guard(ORIG, cand, [6])
    assert ok and ch == [6]


def test_guard_ignores_semicolons_in_for_header():
    src = "module m(input clk, output reg [7:0] q);\n  integer i;\n  always @(posedge clk)\n    for (i=0;i<8;i=i+1) q[i] <= ~q[i];\nendmodule\n"
    ok, ch, _ = line_guard(src, src.replace("i<8", "i<=7"), [4])
    assert ok and ch == [4]


def test_guard_allows_blank_line_and_indent_changes():
    cand = ORIG.replace("    assign y = ~(a ^ b);", "\n  assign y = a ^ b;")
    ok, ch, _ = line_guard(ORIG, cand, [6])
    assert ok and ch == [6]


@pytest.mark.skipif(not PAIRS, reason="dataset is missing")
def test_guard_accepts_true_fix_for_every_pair():
    """There must be no false rejection: the answer key (fixed) of all 737 pairs
    must pass the guard with the suspect list = bug line only."""
    bad = []
    for p in PAIRS:
        d = json.loads(p.read_text(encoding="utf-8"))
        ok, ch, viol = line_guard(d["buggy"], d["fixed"], [d["bug_line"]], tol=0)
        if not ok or ch != [d["bug_line"]]:
            bad.append((p.stem, ch, viol))
    assert not bad, bad[:5]


def test_cached_response_violating_new_guard_is_not_replayed(tmp_path):
    f = Fixer(results_dir=str(tmp_path))
    msgs = build_messages("xor", ORIG, [6])
    stuffed = ORIG.replace("~(a ^ b);", "~(a ^ b); assign y = a ^ b;")
    f._cache_save(f._cache_key(msgs), {"response": f"```verilog\n{stuffed}```"})
    calls = []
    good = ORIG.replace("~(a ^ b)", "a ^ b")
    f._call_api = lambda messages: calls.append(1) or f"```verilog\n{good}```"
    r = f.fix(ORIG, [6], spec="xor")
    assert len(calls) == 1 and not r.cached and r.guard_ok and r.candidate == good


def test_parse_fenced_block():
    assert "module TopModule" in parse_code("bla\n```verilog\nmodule TopModule; endmodule\n```\nafter")
    assert parse_code("no code here") == ""


def test_history_appears_in_prompt_and_changes_cache_key(tmp_path):
    f = Fixer(results_dir=str(tmp_path))
    m0 = build_messages("spec", ORIG, [6])
    m1 = build_messages("spec", ORIG, [6], history=["Changed line 6: `x` -> `y` -> FAIL, 9 mismatches"])
    assert "Previous attempts" not in m0[1]["content"]
    assert "Previous attempts" in m1[1]["content"] and "9 mismatches" in m1[1]["content"]
    assert f._cache_key(m0) != f._cache_key(m1)


def test_no_history_keeps_old_prompt_format():
    """Without history, the iteration-1 prompt is exactly the old format."""
    assert build_messages("s", ORIG, [6]) == build_messages("s", ORIG, [6], history=[])


def test_replay_cache_hit_needs_no_api(tmp_path):
    calls = []
    f = Fixer(results_dir=str(tmp_path))
    fixed = ORIG.replace("~(a ^ b)", "a ^ b")
    f._call_api = lambda messages: calls.append(1) or f"```verilog\n{fixed}```"
    r1 = f.fix(ORIG, [6], spec="xor")
    r2 = f.fix(ORIG, [6], spec="xor")
    assert r1.guard_ok and not r1.cached
    assert r2.cached and r2.candidate == r1.candidate
    assert len(calls) == 1


def test_spec_is_the_only_problem_text_in_prompt():
    """The prompt contains only the given spec, not the bug description."""
    m = build_messages("REAL SPEC TEXT", ORIG, [6])
    assert "REAL SPEC TEXT" in m[1]["content"]


# --- Phase 7: neutralisation tricks through expressions --------------------

PROB069_BUGGY = (
    "module TopModule (input x3, input x2, input x1, output f);\n"
    "  assign f = ( ~x3 & x2 & ~x1 ) |\n"
    "             ( ~x3 & x2 & x1 ) |\n"
    "             ( x3 & ~x2 | x1 ) |\n"
    "             ( x3 & x2 & x1 ) ;\n"
    "endmodule\n"
)


@pytest.mark.parametrize("line9", [
    # Real AI candidates from the GATE 2 stress run. Bug line (4) is untouched.
    "  assign f = ( ~x2 & ( x3 ^ x1 ) ) ? 1'b0 : ( ~x3 & x2 & ~x1 ) |",
    "  assign f = 1'b1 ? ( x3 & x1 ) | ( ~x3 & x2 ) :",
])
def test_guard_rejects_ternary_that_turns_bug_line_into_dead_code(line9):
    cand = PROB069_BUGGY.replace("  assign f = ( ~x3 & x2 & ~x1 ) |", line9)
    _ch, _out, structural = guard_check(PROB069_BUGGY, cand, [2])
    assert structural and "too much new logic" in structural[0][1]


@pytest.mark.parametrize("old,new", [
    ("  assign y = a | b;", "  assign y = ~(a | b);"),       # negation: +3 tokens, upper bound
    ("  assign y = ~a | b;", "  assign y = ~(a | b);"),      # paren_drop
    ("  assign y = a;", "  assign y = a; // komentar panjang sekali di sini"),
    ("  assign y = a == b || a == c || a == d;", "  assign y = a != e;"),  # shrinks
])
def test_guard_allows_small_token_edits(old, new):
    code = f"module m;\n{old}\nendmodule\n"
    ok, _ch, _v = line_guard(code, code.replace(old, new), [2])
    assert ok


# --- Phase 7: model call deadline ------------------------------------------


def test_timeout_is_hard_even_when_a_grandchild_holds_the_pipe():
    """GATE 2, Prob093: the limit was 300 s but it actually took 524.8 s, because `node` under
    `cmd /c` still held stdout. Here the grandchild stays alive for 30 seconds."""
    import subprocess
    import time

    from src.agent_b_fixer import run_with_hard_timeout

    parent = (
        "import subprocess,sys,time;"
        f"subprocess.Popen([{sys.executable!r},'-c','import time;time.sleep(30)']);"
        "time.sleep(60)"
    )
    t = time.time()
    with pytest.raises(subprocess.TimeoutExpired):
        run_with_hard_timeout([sys.executable, "-c", parent], "", timeout=2)
    assert time.time() - t < 15


def test_hard_timeout_returns_output_of_normal_process():
    from src.agent_b_fixer import run_with_hard_timeout

    cp = run_with_hard_timeout([sys.executable, "-c", "import sys;print(sys.stdin.read().upper())"], "halo", timeout=30)
    assert cp.returncode == 0 and cp.stdout.strip() == "HALO"


# --- Phase 7: escalation prompt --------------------------------------------


def _long_module(n=40):
    body = "\n".join(f"  assign y{i} = a{i} & b{i};" for i in range(n))
    return f"module m(input a, output y);\n{body}\nendmodule\n"


def test_wide_prompt_uses_one_numbered_listing_instead_of_snippets():
    code = _long_module()
    msg = build_messages("spec", code, list(range(2, 42)))[1]["content"]
    assert "  21 |   assign y19 = a19 & b19;" in msg
    assert "- line 21 (rule=" not in msg
    # Without this summary the prompt would contain 40 x 11 snippet lines.
    assert msg.count("assign y19 ") == 2


def test_prompt_of_ten_suspects_keeps_snippet_format():
    msg = build_messages("spec", _long_module(), list(range(2, 12)))[1]["content"]
    assert "- line 2 (rule=" in msg and "Numbered listing" not in msg


def test_structural_guard_still_applies_with_all_lines_as_suspects():
    code = _long_module(3)
    stuffed = code.replace("assign y1 = a1 & b1;", "assign y1 = a1 | b1; assign y2 = a2;")
    ok, _changed, _viol = line_guard(code, stuffed, [1, 2, 3, 4, 5])
    assert ok is False
