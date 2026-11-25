"""Format edit v3 + guard v2 (src/edit_format.py)."""

import json
from pathlib import Path

import pytest

from src.edit_format import MAX_CHANGED_LINES, apply_edits, diff_as_edits, format_edit, parse_edits
from tools.stitch import parse_module

ROOT = Path(__file__).resolve().parent.parent
PAIRS = sorted((ROOT / "data" / "injected").glob("*.json"))
X400 = sorted(p for p in (ROOT / "data" / "stitched" / "X400").glob("*") if (p / "meta.json").exists())

CODE = "module TopModule(input a, b, output out);\n  wire t;\n  assign t = a;\n  assign out = ~(~(a^b));\nendmodule\n"
ALL = range(1, 6)


def fragment(code: str, bug_line: int):
    m = parse_module(code)
    c = next(c for c in m.chunks if c.first <= bug_line <= c.last)
    return range(c.first, c.last + 1)


def test_single_edit_is_applied():
    r = apply_edits(CODE, format_edit(4, 4, ["  assign out = ~(~(a^b));"], ["  assign out = ~(a^b);"]), ALL)
    assert r.error is None and r.changed_lines == [4]
    assert r.candidate.splitlines()[3] == "  assign out = ~(a^b);" and r.candidate.endswith("\n")


def test_old_text_must_match_the_numbered_line():
    r = apply_edits(CODE, format_edit(3, 3, ["  assign out = ~(~(a^b));"], ["  assign out = ~(a^b);"]), ALL)
    assert r.candidate is None and "does not match line 3" in r.error and "assign t = a;" in r.error


def test_whitespace_differences_in_old_are_ignored():
    r = apply_edits(CODE, format_edit(4, 4, ["assign   out = ~(~(a^b));"], ["  assign out = ~(a^b);"]), ALL)
    assert r.error is None


def test_edit_outside_allowed_lines_is_rejected():
    r = apply_edits(CODE, format_edit(3, 3, ["  assign t = a;"], ["  assign t = b;"]), [4])
    assert r.candidate is None and "may not be edited" in r.error


def test_adding_statements_is_allowed_but_size_is_capped():
    ok = apply_edits(CODE, format_edit(3, 3, ["  assign t = a;"], ["  assign t = a;", "  wire u;"]), ALL)
    assert ok.error is None and ok.candidate.count("\n") == CODE.count("\n") + 1
    big = format_edit(3, 3, ["  assign t = a;"], ["  wire u;"] * (MAX_CHANGED_LINES + 1))
    r = apply_edits(CODE, big, ALL)
    assert r.candidate is None and f"at most {MAX_CHANGED_LINES}" in r.error


def test_noop_overlap_and_garbage_are_rejected():
    assert "change nothing" in apply_edits(CODE, format_edit(3, 3, ["  assign t = a;"], ["  assign t = a;"]), ALL).error
    two = format_edit(3, 4, ["  assign t = a;", "  assign out = ~(~(a^b));"], ["x;", "y;"]) + "\n" + format_edit(4, 4, ["  assign out = ~(~(a^b));"], ["z;"])
    assert "overlaps" in apply_edits(CODE, two, ALL).error
    assert "no EDIT block" in apply_edits(CODE, "```verilog\nmodule x; endmodule\n```", ALL).error


BLOCK = "module TopModule(input clk, input reset, output reg q);\n  always @(negedge clk) begin\n    if (reset)\n      q <= 1'b0;\n    else\n      q <= ~q;\n  end\nendmodule\n"
OLD_BLOCK = BLOCK.split("\n")[1:7]


def test_copying_a_whole_block_counts_only_lines_that_change():
    # Uji coba 25 Nov: model menyalin potongan 2-7 utuh dan hanya mengubah satu baris.
    new = ["  always @(posedge clk) begin"] + OLD_BLOCK[1:]
    r = apply_edits(BLOCK, format_edit(2, 7, OLD_BLOCK, new), range(2, 8))
    assert r.error is None and r.changed_lines == [2]
    many = [l + " // x" for l in OLD_BLOCK]
    assert f"at most {MAX_CHANGED_LINES}" in apply_edits(BLOCK, format_edit(2, 7, OLD_BLOCK, many), range(2, 8)).error


def test_missing_end_at_the_end_of_the_reply_is_tolerated():
    text = format_edit(4, 4, ["  assign out = ~(~(a^b));"], ["  assign out = ~(a^b);"]).rsplit("\nEND", 1)[0]
    r = apply_edits(CODE, text, ALL)
    assert r.error is None and r.changed_lines == [4]
    two = text + "\n" + format_edit(2, 2, ["  wire t;"], ["  wire t, u;"])
    assert len(parse_edits(two)) == 2


def test_multiple_edits_and_code_fences():
    text = "```\n" + format_edit(4, 4, ["  assign out = ~(~(a^b));"], ["  assign out = ~(a^b);"]) + "\n" + format_edit(2, 2, ["  wire t;"], ["  wire t, u;"]) + "\n```"
    assert len(parse_edits(text)) == 2
    r = apply_edits(CODE, text, ALL)
    assert r.error is None and r.changed_lines == [2, 4]


@pytest.mark.parametrize("path", PAIRS, ids=lambda p: p.stem)
def test_every_answer_key_is_a_valid_edit_inside_the_oracle_fragment(path):
    d = json.loads(path.read_text(encoding="utf-8"))
    edits, ranges = diff_as_edits(d["buggy"], d["fixed"])
    assert ranges and all(a == d["bug_line"] for a, _ in ranges)
    r = apply_edits(d["buggy"], edits, fragment(d["buggy"], d["bug_line"]))
    assert r.error is None and r.candidate == d["fixed"]


@pytest.mark.parametrize("pdir", X400, ids=lambda p: p.name)
def test_every_x400_answer_key_is_a_valid_edit_inside_the_fragment(pdir):
    meta = json.loads((pdir / "meta.json").read_text(encoding="utf-8"))
    top = (pdir / "buggy.sv").read_text(encoding="utf-8")
    ref = (pdir / "ref.sv").read_text(encoding="utf-8").replace("module RefModule", "module TopModule", 1)
    edits, ranges = diff_as_edits(top, ref)
    assert [a for a, _ in ranges] == meta["bug_lines"]
    lo, hi = meta["fragment"]
    r = apply_edits(top, edits, range(lo, hi + 1))
    assert r.error is None and r.candidate == ref
