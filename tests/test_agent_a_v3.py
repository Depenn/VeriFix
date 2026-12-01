"""Agent A v3 (src/agent_a_v3.py)."""

import inspect
import json
from pathlib import Path

import pytest

import src.agent_a_v3 as a3
from src.agent_a_v3 import fragments, localize_v3

ROOT = Path(__file__).resolve().parent.parent
CACHE = ROOT / "eval" / "a3_cache"


def rw(code):
    _m, frs = fragments(code)
    return [(sorted(f.writes), sorted(f.reads)) for f in frs]


def mod(body, ports="input clk, input [3:0] a, input b, output reg [3:0] q, output y"):
    return f"module TopModule({ports});\n{body}\nendmodule\n"


def test_concat_index_and_comparison_after_assignment():
    code = mod("  always @(posedge clk) {q[1], q[0]} <= {a[0], b};\n  assign y = a <= q;")
    (w1, r1), (w2, r2) = rw(code)
    assert w1 == ["q"] and set(r1) == {"a", "b", "clk"}
    assert w2 == ["y"] and set(r2) == {"a", "q"}  # the second `<=` is a comparison


def test_index_expression_is_read_not_written():
    code = mod("  always @(posedge clk) q[a[1:0]] <= b;")
    [(w, r)] = rw(code)
    assert w == ["q"] and "a" in r and "q" not in r


def test_declaration_with_initializer_reads_its_expression():
    code = mod("  wire [3:0] e = {q[2:0], b};\n  parameter A = 0, B = 1;\n  assign y = e[0];")
    (w1, r1), (w2, _r2), _ = rw(code)
    assert w1 == ["e"] and set(r1) == {"q", "b"}
    assert w2 == ["A", "B"]


@pytest.mark.parametrize("body,rule", [
    ("  always @(posedge clk) q = a;", "L1"),
    ("  always @(*) q <= a;", "L2"),
    ("  always @(a) q = a + b;", "L3"),
    ("  always @(*) case (a)\n    4'h1: q = 1;\n    4'h1: q = 2;\n    default: q = 0;\n  endcase", "L4"),
])
def test_lint_rules(body, rule):
    _m, frs = fragments(mod(body))
    assert any(l.startswith(rule) for f in frs for l in f.lint)


def test_clean_code_has_no_lint():
    body = "  always @(posedge clk) q <= a;\n  always @(*) case (a)\n    4'h1: q = 1;\n    default: q = 0;\n  endcase"
    _m, frs = fragments(mod(body))
    assert not any(f.lint for f in frs)


def test_failing_output_cone_ranks_its_driver_first():
    code = mod("  assign y = b;\n  always @(posedge clk) q <= a;")
    log = "Hint: Output 'y' has 5 mismatches. First mismatch occurred at time 5.\nHint: Output 'q' has no mismatches.\n"
    ranked = localize_v3(code, log)
    assert ranked[0].first == 2 and ranked[0].candidate and not ranked[1].candidate


def test_api_takes_only_code_and_log():
    params = list(inspect.signature(localize_v3).parameters)
    assert params == ["code", "sim_log", "weights", "use_intersection"]
    src = inspect.getsource(a3)
    # answer-key data access (not words inside comments)
    for forbidden in ("injected", "meta.json", "bug_line", "_ref.sv", '"fixed"', '"operator"', "stitched", "open("):
        assert forbidden not in src.split('"""', 2)[-1], forbidden


def test_agent_a_v3_is_unchanged_since_freeze():
    import subprocess
    freeze = ROOT / "eval" / "agent_a_v3_freeze.json"
    if not freeze.exists():
        pytest.skip("belum dibekukan")
    commit = json.loads(freeze.read_text(encoding="utf-8"))["commit"]
    # tools/stitch.py is included: Agent A's fragment parser lives there.
    r = subprocess.run(["git", "diff", "--quiet", "--ignore-cr-at-eol", commit, "--", "src/agent_a_v3.py", "tools/stitch.py"], cwd=ROOT)
    assert r.returncode == 0, "Agent A v3 berubah setelah dibekukan; angka heldout tidak berlaku lagi"


def _cases(tier):
    if tier == "S":
        for p in sorted((ROOT / "data" / "injected").glob("*.json")):
            d = json.loads(p.read_text(encoding="utf-8"))
            yield p.stem, d["buggy"], [d["bug_line"]]
    else:
        for pdir in sorted((ROOT / "data" / "stitched" / tier).glob("*")):
            if (pdir / "meta.json").exists():
                yield pdir.name, (pdir / "buggy.sv").read_text(encoding="utf-8"), json.loads((pdir / "meta.json").read_text(encoding="utf-8"))["bug_lines"]


@pytest.mark.parametrize("tier", ["S", "X400"])
def test_bug_fragment_is_always_in_the_cone_intersection(tier):
    if not (CACHE / tier).exists():
        pytest.skip("cache log belum dibuat")
    miss = []
    for pair, code, bug in _cases(tier):
        ranked = localize_v3(code, (CACHE / tier / f"{pair}.log").read_text(encoding="utf-8"))
        tgt = next(f for f in ranked if f.first <= bug[0] <= f.last)
        if not tgt.candidate:
            miss.append(pair)
    assert miss == []
