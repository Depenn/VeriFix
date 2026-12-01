"""The answer key must not reach the v3 prompt (Blueprint v3 §8 rule 3).

The only exception: the fragment range containing the bug in condition K4.
"""

import json
from pathlib import Path

import pytest

from scripts.run_f1 import load_case
from src.agent_b_v3 import build_edit_messages, build_regen_messages

ROOT = Path(__file__).resolve().parent.parent
F1 = [l.strip() for l in (ROOT / "eval" / "f1_pairs.txt").read_text(encoding="utf-8").splitlines() if l.strip()]
CASES = [(t, p) for p in F1 for t in ("S", "X400") if t == "S" or (ROOT / "data" / "stitched" / t / p / "meta.json").exists()]


def prompts(tier, pair):
    c = load_case(tier, pair)
    out = {"K1": build_edit_messages("K1", c["spec"], c["buggy"], c["fragment"]),
           "K4": build_edit_messages("K4", c["spec"], c["buggy"], c["fragment"])}
    if tier == "S":
        out["K0"] = build_regen_messages(c["spec"])
    return c, {k: "\n".join(m["content"] for m in v) for k, v in out.items()}


def answer_lines(tier, pair, c):
    """The text of the CORRECT bug line that does not appear in the broken code."""
    if tier == "S":
        fixed = json.loads((ROOT / "data" / "injected" / f"{pair}.json").read_text(encoding="utf-8"))["fixed"].split("\n")
    else:
        fixed = (ROOT / "data" / "stitched" / tier / pair / "ref.sv").read_text(encoding="utf-8").split("\n")
    buggy = {l.strip() for l in c["buggy"].split("\n")}
    return [fixed[b - 1].strip() for b in c["bug_lines"] if fixed[b - 1].strip() not in buggy]


@pytest.mark.parametrize("tier,pair", CASES)
def test_answer_key_never_reaches_the_prompt(tier, pair):
    c, ps = prompts(tier, pair)
    d = json.loads((ROOT / "data" / "injected" / f"{pair}.json").read_text(encoding="utf-8"))
    keys = answer_lines(tier, pair, c)
    for cond, text in ps.items():
        assert "RefModule" not in text, cond
        assert d["operator"] not in text and d["description"] not in text, cond
        for k in keys:
            assert k not in text, (cond, k)
        assert pair not in text and d["problem"] not in text, cond


@pytest.mark.parametrize("tier,pair", CASES)
def test_only_k4_gets_a_location(tier, pair):
    c, ps = prompts(tier, pair)
    lo, hi = c["fragment"]
    assert f"inside lines {lo}-{hi}" in ps["K4"]
    assert "inside lines" not in ps["K1"]
    # K1 and K4 differ only in the location sentence
    assert ps["K1"].split("\n", 1)[1] == ps["K4"].split("\n", 1)[1] or len(ps["K1"]) - len(ps["K4"]) < 80


@pytest.mark.parametrize("pair", F1)
def test_regen_never_sees_the_buggy_code(pair):
    c, ps = prompts("S", pair)
    bug_text = c["buggy"].split("\n")[c["bug_lines"][0] - 1].strip()
    assert bug_text not in ps["K0"]
    assert "Current code" not in ps["K0"]
