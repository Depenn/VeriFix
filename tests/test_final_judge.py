"""Final judge (src/final_judge.py), evidence package (src/evidence.py), graded score."""

import json
import shutil
import tempfile
from pathlib import Path

import pytest

from src.agent_c_validator import ValidationResult, Validator, graded_score
from src.evidence import build_evidence, render_evidence
from src.final_judge import (
    VERDICT_DIFFERENT,
    VERDICT_EQUIVALENT,
    VERDICT_UNKNOWN,
    YOSYS,
    formal_equiv,
    fresh_stimulus,
    judge,
    normalize_verdict,
)

ROOT = Path(__file__).resolve().parent.parent
HAS_YOSYS = shutil.which("yosys") is not None or YOSYS.exists()


def pair(name):
    d = json.loads((ROOT / "data" / "injected" / f"{name}.json").read_text(encoding="utf-8"))
    ref = (ROOT / "Dataset" / "patched" / f"{d['problem']}_ref.sv").read_text(encoding="utf-8")
    return d, ref


@pytest.mark.skipif(not HAS_YOSYS, reason="yosys is not available")
@pytest.mark.parametrize("name", [
    "Prob012_xnorgate__logic_invert__L8",          # combinational
    "Prob038_count15__posedge_to_negedge__L8",     # different clock edge
    "Prob047_dff8ar__if_negate__L10",              # asynchronous reset
    "Prob104_mt2015_muxdff__initial_value__L10",   # initial value (wrong with -set-init-zero)
    "Prob120_fsm3s__if_negate__L23",               # FSM
    "Prob095_review2015_fsmshift__if_negate__L23", # always_comb with a latch (used to be ERROR)
    "Prob113_2012_q1g__case_value__L11",           # case -> ROM (used to be "No SAT model")
])
def test_formal_judge_separates_fixed_from_buggy(name):
    d, ref = pair(name)
    assert formal_equiv(ref, d["fixed"]).verdict == VERDICT_EQUIVALENT
    assert formal_equiv(ref, d["buggy"]).verdict == VERDICT_DIFFERENT


@pytest.mark.skipif(not HAS_YOSYS, reason="yosys is not available")
def test_rewritten_but_equivalent_code_is_equivalent():
    _, ref = pair("Prob012_xnorgate__logic_invert__L8")
    cand = "module TopModule(input a, input b, output out);\n  assign out = (a == b);\nendmodule\n"
    assert formal_equiv(ref, cand).verdict == VERDICT_EQUIVALENT


def test_legacy_verdicts_are_normalized():
    assert normalize_verdict("SETARA") == VERDICT_EQUIVALENT
    assert normalize_verdict("BEDA") == VERDICT_DIFFERENT
    assert normalize_verdict("TAK-TAHU") == VERDICT_UNKNOWN
    assert normalize_verdict(VERDICT_EQUIVALENT) == VERDICT_EQUIVALENT
    assert normalize_verdict(None) is None


def test_fresh_stimulus_and_judge(tmp_path):
    d, ref = pair("Prob012_xnorgate__logic_invert__L8")
    assert fresh_stimulus(ref, d["fixed"], tmp_path / "a")["ok"]
    assert not fresh_stimulus(ref, d["buggy"], tmp_path / "b")["ok"]
    j = judge(ref, d["buggy"], lolos=True, work=tmp_path / "c", formal=HAS_YOSYS)
    assert j["benar"] is False  # a fake "pass" is caught by fresh stimulus


def test_evidence_table_shows_first_divergence(tmp_path):
    d, _ = pair("Prob012_xnorgate__logic_invert__L8")
    (tmp_path / "c.sv").write_text(d["buggy"], encoding="utf-8")
    r = Validator(workdir=tmp_path / "v").validate(str(tmp_path / "c.sv"), str(ROOT / "Dataset/patched/Prob012_xnorgate_test.sv"),
                                                   ref_v_path=str(ROOT / "Dataset/patched/Prob012_xnorgate_ref.sv"))
    ev = build_evidence(Path(r.sim_log).read_text(), Path(r.vcd_path))
    first = next(row for row in ev["table"] if row["first_mismatch"])
    assert first["time"] == 5 and first["inputs"] == {"a": "0", "b": "0"}
    assert first["expected"] == {"out": "1"} and first["actual"] == {"out": "0"}
    assert "first mismatch" in render_evidence(ev)


def test_graded_score():
    assert graded_score(None) == -2.0
    assert graded_score(ValidationResult(status="FAIL", mismatch=True)) == -1.0
    assert graded_score(ValidationResult(status="FAIL", mismatch=True, mismatches=50, samples=200)) == 0.75
    assert graded_score(ValidationResult(status="PASS", mismatch=False, mismatches=0, samples=200)) == 1.0
