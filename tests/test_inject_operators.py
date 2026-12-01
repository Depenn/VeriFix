"""Regression for the bug-injection engine operators (`src/inject.py`)."""

from inject import (
    OPERATORS,
    mutate,
    op_case_value,
    op_cmp_flip,
    op_if_negate,
    op_logic_invert,
    op_nonblocking_swap,
    op_paren_drop,
    op_posedge_to_negedge,
    op_sens_drop,
    op_width_truncate,
    to_candidate,
)


def test_sens_drop_replaces_sensitivity_not_appends():
    """`always @(*) begin` must become `always @(out) begin`, not be appended."""
    new, detail = op_sens_drop(["  always @(*) begin", "    out = '1;"], 0)
    assert new == "  always @(out) begin"
    assert "@(*)" not in new
    assert "sensitivitas" in detail


def test_sens_drop_without_begin():
    new, _ = op_sens_drop(["  always @(*)", "    q <= d;"], 0)
    assert new == "  always @(q)"


def test_sens_drop_always_star_form():
    new, _ = op_sens_drop(["  always @* begin", "    x = y;"], 0)
    assert new == "  always @(x) begin"


def test_sens_drop_no_candidate():
    assert op_sens_drop(["  always @(posedge clk)", "    q <= d;"], 0) is None


def test_if_negate():
    new, _ = op_if_negate(["  if (areset) state <= A;"], 0)
    assert new == "  if (!(areset)) state <= A;"


def test_case_value_toggles_label():
    new, _ = op_case_value(["  4'h3: out = d;"], 0)
    assert new.endswith("out = d;")
    assert "4'h2" in new


def test_logic_invert_wraps_rhs():
    new, _ = op_logic_invert(["  assign out = a | b;"], 0)
    assert new == "  assign out = ~(a | b);"


def test_paren_drop():
    new, _ = op_paren_drop(["  assign y = ~(a ^ b);"], 0)
    assert new == "  assign y = ~a ^ b;"


def test_cmp_flip_avoids_assignment():
    # `<=` in LHS position is an assignment and must not be flipped.
    assert op_cmp_flip(["  q <= d;"], 0) is None
    new, _ = op_cmp_flip(["  if (a == b) y = 1;"], 0)
    assert "!=" in new


def test_width_truncate():
    new, _ = op_width_truncate(["  4'b1010: x = 1;"], 0)
    assert "4'b101" in new and "4'b1010" not in new


def test_posedge_to_negedge():
    new, _ = op_posedge_to_negedge(["  always @(posedge clk)"], 0)
    assert "negedge" in new and "posedge" not in new


def test_nonblocking_to_blocking_in_comb():
    lines = ["  always @(*) begin", "    y <= a;", "  end"]
    new, _ = op_nonblocking_swap(lines, 1)
    assert new.strip() == "y = a;"


def test_mutate_records_ground_truth_line():
    text = "module TopModule (input a, input b, output y);\n  assign y = a ^ b;\nendmodule\n"
    muts = mutate(text, only=["logic_invert"])
    assert len(muts) == 1
    m = muts[0]
    assert m.line == 2
    assert "~(" in m.text
    assert m.text.splitlines()[1].strip() == "assign y = ~(a ^ b);"


def test_to_candidate_renames_module():
    assert "module TopModule" in to_candidate("module RefModule;\nendmodule\n")
    assert "RefModule" not in to_candidate("module RefModule;\nendmodule\n")


def test_all_operators_registered():
    for name in [
        "logic_invert",
        "op_swap",
        "paren_drop",
        "cmp_flip",
        "width_truncate",
        "posedge_to_negedge",
        "case_value",
        "if_negate",
        "sens_drop",
        "initial_value",
    ]:
        assert name in OPERATORS
