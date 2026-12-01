"""Regression: Agent B must not receive the answer key from the bug-injection engine.

Until 2 Nov 2026, `scripts/run_pipeline.py` sent `description`
("if condition inverted") as the spec. This test prevents that leak from returning.
"""

import importlib.util
import json
from pathlib import Path

import pytest

from agent_b_fixer import build_messages
from spec import load_spec

ROOT = Path(__file__).resolve().parent.parent
PAIRS = sorted((ROOT / "data" / "injected").glob("*.json"))


def _load(p):
    return json.loads(p.read_text(encoding="utf-8"))


def test_dataset_present():
    assert len(PAIRS) > 0


@pytest.mark.parametrize("pair", PAIRS, ids=lambda p: p.stem)
def test_real_spec_does_not_contain_bug_description(pair):
    d = _load(pair)
    spec = load_spec(d["problem"])
    assert spec, "spec asli kosong"
    assert d["description"] not in spec
    assert d.get("detail", "") not in spec or not d.get("detail")


def test_prompt_to_agent_b_has_no_answer_key():
    d = _load(ROOT / "data" / "injected" / "Prob012_xnorgate__logic_invert__L8.json")
    msgs = build_messages(load_spec(d["problem"]), d["buggy"], [8])
    prompt = "\n".join(m["content"] for m in msgs)
    assert "XNOR" in prompt  # the real VerilogEval spec
    assert d["description"] not in prompt
    assert d["operator"] not in prompt


def test_missing_spec_raises_instead_of_falling_back():
    with pytest.raises(FileNotFoundError):
        load_spec("Prob999_tidak_ada")


def test_no_script_feeds_bug_description_as_spec():
    """Regression 5 Nov 2026: `scripts/compare_backends.py` still sent
    `description` to Agent B even though `run_pipeline.py` had been fixed.
    The only exception: `leak_ablation.py`, which DELIBERATELY creates
    leaky conditions for the comparison experiment."""
    import re

    pat = re.compile(r"spec\s*=\s*[^\n]*[\"'](description|detail)[\"']")
    offenders = []
    for p in list((ROOT / "src").glob("*.py")) + list((ROOT / "scripts").glob("*.py")):
        if p.name == "leak_ablation.py":
            continue
        for n, line in enumerate(p.read_text(encoding="utf-8").splitlines(), 1):
            if pat.search(line):
                offenders.append(f"{p.name}:{n}: {line.strip()}")
    assert not offenders, offenders


def test_run_pipeline_passes_real_spec():
    spec_ = importlib.util.spec_from_file_location("run_pipeline", ROOT / "scripts" / "run_pipeline.py")
    mod = importlib.util.module_from_spec(spec_)
    spec_.loader.exec_module(mod)

    seen = {}

    class FakeOrch:
        def run(self, **kw):
            seen.update(kw)
            return {}

    name = "Prob028_m2014_q4a__if_negate__L9"
    mod.run_pair(FakeOrch(), name)
    d = _load(ROOT / "data" / "injected" / f"{name}.json")
    assert seen["spec"] == load_spec(d["problem"])
    assert d["description"] not in seen["spec"]
