"""Tier O (F5): new operators, the answer key as a v2 edit guard, and no leakage.

- The Tier O registry is separate from the old registry (the 737 pairs are unchanged).
- Every Tier O answer key = one EDIT block inside the oracle fragment that passes guard v2
  (equivalent to the 737/737 F4 requirement), for S and the OX400 assembly.
- The Tier O prompt does not contain the operator name/description, the correct code, or the problem name.
"""

import json
import re
from pathlib import Path

import pytest

from src.edit_format import apply_edits, diff_as_edits
from src.inject import OPERATORS
from src.inject_o import OPERATORS_O, mutate_o
from tools.stitch import parse_module

ROOT = Path(__file__).resolve().parent.parent
O_PAIRS = sorted((ROOT / "data" / "injected_o").glob("Prob*.json"))
OX400 = sorted(p for p in (ROOT / "data" / "stitched" / "OX400").glob("*") if (p / "meta.json").exists())


def test_registries_are_separate_and_have_six_new_operators():
    assert len(OPERATORS_O) == 6 and not set(OPERATORS_O) & set(OPERATORS)


SRC = """module TopModule (
  input clk,
  input reset,
  input [3:0] a,
  input [3:0] b,
  input s,
  output reg [3:0] q,
  output y
);
  parameter A=0, B=1, C=2;
  reg [1:0] state, next;
  always @(*) begin
    case (state)
      A: next = s ? B : A;
      B: next = C;
      default: next = A;
    endcase
  end
  always @(posedge clk) begin
    if (reset) state <= A;
    else state <= next;
  end
  always @(posedge clk)
    if (reset) q <= 4'd0;
    else q <= (q == 4'd9) ? 4'd0 : q + 1;
  assign y = a[2] & (state == C);
endmodule
"""


def _muts(op):
    lines = SRC.split("\n")
    return {m.line: m.text.split("\n")[m.line - 1].strip() for m in mutate_o(SRC, [op])}


def test_each_operator_changes_exactly_one_line_and_keeps_line_count():
    for op in OPERATORS_O:
        for m in mutate_o(SRC, [op]):
            a, b = SRC.split("\n"), m.text.split("\n")
            assert len(a) == len(b) and sum(x != y for x, y in zip(a, b)) == 1, op


def test_operator_examples():
    assert _muts("branch_swap")[14] == "A: next = s ? A : B;"
    assert _muts("reset_value")[20] == "if (reset) state <= B;"
    assert _muts("reset_value")[24] == "if (reset) q <= 4'd1;"
    assert _muts("bit_index_shift")[26] == "assign y = a[3] & (state == C);"
    st = _muts("state_target_swap")
    assert st[15] == "B: next = A;" and 20 not in st and 26 not in st  # not a reset, not a comparison
    assert _muts("const_off_by_one")[25].startswith("else q <= (q == 4'd10)")
    vs = _muts("var_swap")
    assert all("reset" not in v.split("=", 1)[1] and "clk" not in v for v in vs.values())


def _fragment(code, bug_line):
    m = parse_module(code)
    c = next(c for c in m.chunks if c.first <= bug_line <= c.last)
    return range(c.first, c.last + 1)


@pytest.mark.parametrize("path", O_PAIRS, ids=lambda p: p.stem)
def test_every_tier_o_answer_key_is_a_valid_edit_inside_the_oracle_fragment(path):
    d = json.loads(path.read_text(encoding="utf-8"))
    assert d["tier"] == "O" and d["operator"] in OPERATORS_O
    edits, ranges = diff_as_edits(d["buggy"], d["fixed"])
    assert ranges and all(a == d["bug_line"] for a, _ in ranges)
    r = apply_edits(d["buggy"], edits, _fragment(d["buggy"], d["bug_line"]))
    assert r.error is None and r.candidate == d["fixed"]


@pytest.mark.parametrize("pdir", OX400, ids=lambda p: p.name)
def test_every_ox400_answer_key_is_a_valid_edit_inside_the_fragment(pdir):
    meta = json.loads((pdir / "meta.json").read_text(encoding="utf-8"))
    top = (pdir / "buggy.sv").read_text(encoding="utf-8")
    ref = (pdir / "ref.sv").read_text(encoding="utf-8").replace("module RefModule", "module TopModule", 1)
    edits, ranges = diff_as_edits(top, ref)
    assert [a for a, _ in ranges] == meta["bug_lines"]
    lo, hi = meta["fragment"]
    r = apply_edits(top, edits, range(lo, hi + 1))
    assert r.error is None and r.candidate == ref


def _standard_spec(problem: str) -> bool:
    from src.spec import load_spec
    from tools.stitch import _INTRO
    return bool(_INTRO.search(load_spec(problem)))


# The VerilogEval "debug" problems (Prob062, Prob123, Prob131, Prob132) put code in their spec,
# so the correct line can show up in the Tier S prompt. These problems cannot be assembled into tier X
# (build_tier_x rejects them), so they never enter the F6 sample (which must be valid in X).
LEAK_CASES = [("OS", p.stem) for p in O_PAIRS[::25] if _standard_spec(p.stem.split("__")[0])] + [("OX400", p.name) for p in OX400[::3]]


def test_code_in_spec_problems_never_reach_tier_x():
    for p in OX400:
        assert _standard_spec(p.name.split("__")[0])
    for f in ("f6_inti_pairs.txt", "f6_o_pairs.txt"):
        path = ROOT / "eval" / f
        if path.exists():
            for line in path.read_text(encoding="utf-8").splitlines():
                if line and not line.startswith("#"):
                    assert _standard_spec(line.split("__")[0]), line


@pytest.mark.parametrize("tier,pair", LEAK_CASES)
def test_tier_o_answer_key_never_reaches_the_prompt(tier, pair):
    from scripts.run_f1 import load_case
    from src.agent_b_v3 import build_edit_messages
    c = load_case(tier, pair)
    d = json.loads((ROOT / "data" / "injected_o" / f"{pair}.json").read_text(encoding="utf-8"))
    if tier == "OS":
        fixed = d["fixed"].split("\n")
    else:
        fixed = (ROOT / "data" / "stitched" / tier / pair / "ref.sv").read_text(encoding="utf-8").split("\n")
    buggy = {l.strip() for l in c["buggy"].split("\n")}
    keys = [fixed[b - 1].strip() for b in c["bug_lines"] if fixed[b - 1].strip() not in buggy]
    for cond in ("K1", "K3", "K4"):
        msgs = build_edit_messages(cond, c["spec"], c["buggy"], c["fragment"], ranges=[list(c["fragment"])] if cond == "K3" else None)
        text = "\n".join(m["content"] for m in msgs)
        assert "RefModule" not in text and pair not in text and d["problem"] not in text
        assert d["operator"] not in text and d["description"] not in text and d["detail"] not in text
        for k in keys:
            assert k not in text, (cond, k)


# --- Tier R (CirFix, F5) -------------------------------------------------------------

R_DIRS = sorted(p for p in (ROOT / "data" / "tier_r").glob("*") if (p / "meta.json").exists())


@pytest.mark.parametrize("pdir", R_DIRS, ids=lambda p: p.name)
def test_tier_r_has_no_planter_notes_and_loads(pdir):
    from scripts.run_f1 import load_case
    from src.agent_b_v3 import build_edit_messages
    buggy = (pdir / "buggy.sv").read_text(encoding="utf-8").lower()
    for w in ("hammad", "wadden", "kgoliya", "ssscrazy", "category", "does not compile"):
        assert w not in buggy
    c = load_case("R", pdir.name)
    text = "\n".join(m["content"] for m in build_edit_messages("K1", c["spec"], c["buggy"], c["fragment"]))
    assert "RefModule" not in text and pdir.name not in text and "cirfix" not in text.lower()


def test_judge_reads_reset_schedule_for_real_reset_names():
    """Bug on the night of 26 Nov: the judge only recognised resets named `n###`; Tier R uses real names."""
    from scripts.f1_report import x_ports
    for pdir in R_DIRS:
        tb = (pdir / "tb.sv").read_text(encoding="utf-8")
        scheduled = set(re.findall(r"^\s*(\w+) <= \(\(\$random\(sd\) & 15\) == 0\)", tb, re.M))
        assert set(x_ports(pdir).resets) == scheduled
    names = {pdir.name.split("__")[0]: set(x_ports(pdir).resets) for pdir in R_DIRS}
    assert names.get("first_counter_overflow") == {"reset"} and names.get("flip_flop") == {"rstn"}
