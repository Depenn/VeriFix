"""Regression for Agent A (`src/agent_a_localizer.py`)."""

from pathlib import Path

import pytest

from agent_a_localizer import Localizer

DATA = Path(__file__).resolve().parent.parent / "data" / "injected"


def rules_at(suspects, line):
    return {s.rule for s in suspects if s.line == line}


def test_duplicate_case_label_is_top_suspect():
    code = "\n".join(
        [
            "module m(input [1:0] s, output reg y);",
            "  always @(*) begin",
            "    case (s)",
            "      2'b00: y = 0;",
            "      2'b01: y = 1;",
            "      2'b01: y = 0;",  # duplicate -> bug
            "      2'b10: y = 1;",
            "    endcase",
            "  end",
            "endmodule",
        ]
    )
    top = Localizer(topk=5).localize_text(code)
    dup_lines = {s.line for s in top if s.rule == "A5dup"}
    # both duplicated labels are flagged (the localizer cannot tell which one is original)
    assert dup_lines == {5, 6}
    assert top[0].rule == "A5dup"


def test_if_negation_is_flagged():
    code = "module m(input a, output reg y);\n  always @(*) if (!(a)) y = 1;\nendmodule\n"
    top = Localizer().localize_text(code)
    assert "IFNEG" in rules_at(top, 2)


def test_truncated_binary_literal_flagged():
    code = "module m(output y);\n  assign y = 8'b1010100;\nendmodule\n"
    top = Localizer().localize_text(code)
    assert "WIDTH" in rules_at(top, 2)


def test_single_signal_sensitivity_flagged():
    code = "module m(input a, output reg y);\n  always @(a)\n    y = a;\nendmodule\n"
    top = Localizer().localize_text(code)
    assert "SENS1" in rules_at(top, 2)


def test_nonblocking_in_combinational_flagged():
    code = "\n".join(
        [
            "module m(input a, output reg y);",
            "  always @(*) begin",
            "    y <= a;",
            "  end",
            "endmodule",
        ]
    )
    top = Localizer().localize_text(code)
    assert "A2" in rules_at(top, 3)


def test_blocking_in_sequential_flagged():
    code = "\n".join(
        [
            "module m(input clk, input a, output reg y);",
            "  always @(posedge clk) begin",
            "    y = a;",
            "  end",
            "endmodule",
        ]
    )
    top = Localizer().localize_text(code)
    assert "A1" in rules_at(top, 3)


def test_negated_rhs_in_assign_flagged():
    code = "module m(input a, output y);\n  assign y = ~(a);\nendmodule\n"
    top = Localizer().localize_text(code)
    assert "NEG_RHS" in rules_at(top, 2)


def test_each_line_appears_once():
    """Regression 5 Nov 2026: a line matching many rules (NEG_RHS + ASSIGN)
    used to take several top-k slots."""
    code = "module m(input a, b, output y, z);\n  assign y = ~(a);\n  assign z = a & b;\nendmodule\n"
    top = Localizer().localize_text(code)
    lines = [s.line for s in top]
    assert len(lines) == len(set(lines))
    assert top[0].line == 2 and top[0].rule == "NEG_RHS"
    assert "ASSIGN" in top[0].reason  # other rules are still recorded
    raw = Localizer().localize_text(code, unique_lines=False)
    assert len([s for s in raw if s.line == 2]) >= 2


def test_sorted_by_confidence_desc():
    code = "module m(input a, output y);\n  assign y = ~(a);\nendmodule\n"
    top = Localizer().localize_text(code)
    confs = [s.confidence for s in top]
    assert confs == sorted(confs, reverse=True)


@pytest.mark.skipif(not DATA.exists() or not any(DATA.glob("*.json")), reason="dataset is missing")
def test_dataset_localization_regression():
    """Regression thresholds over the whole validated bug-pair dataset."""
    import json

    loc = Localizer(topk=10)
    files = sorted(DATA.glob("*.json"))
    found = top1 = 0
    for f in files:
        rec = json.loads(f.read_text(encoding="utf-8"))
        gt = int(rec["bug_line"])
        rank = next((i for i, s in enumerate(loc.localize_text(rec["buggy"]), 1) if s.line == gt), 0)
        found += rank > 0
        top1 += rank == 1
    n = len(files)
    assert found / n >= 0.95, f"found rate drop: {found}/{n}"
    assert top1 / n >= 0.60, f"top-1 drop: {top1}/{n}"


# --- Phase 7: wide list for escalation -------------------------------------

ALL_PAIRS = sorted(DATA.glob("*.json"))


def test_wide_list_starts_with_the_frozen_top10_and_has_unique_lines():
    import json

    loc = Localizer()
    for p in ALL_PAIRS[::37]:
        code = json.loads(p.read_text(encoding="utf-8"))["buggy"]
        top = [s.line for s in loc.localize_text(code)]
        wide = [s.line for s in loc.localize_wide(code)]
        assert wide[: len(top)] == top, p.name
        assert len(wide) == len(set(wide)), p.name


def test_wide_list_reaches_every_bug_line():
    """If a bug line falls outside the wide list, escalation is useless for that pair."""
    import json

    loc = Localizer()
    missed = []
    for p in ALL_PAIRS:
        d = json.loads(p.read_text(encoding="utf-8"))
        lines = {s.line for s in loc.localize_wide(d["buggy"])}
        if not any(abs(d["bug_line"] - x) <= 1 for x in lines):
            missed.append(p.stem)
    assert missed == []
