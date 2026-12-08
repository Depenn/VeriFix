"""Agent C regression: PASS only if the testbench summary is `Mismatches: 0 in N`.

Until 2 Nov 2026 Agent C treated a log containing "no mismatches" as PASS.
On multi-output modules the testbench printed "Output 'x' has no mismatches"
for healthy outputs, so code that was still wrong was graded PASS.
"""

import json
import shutil
import sys
from pathlib import Path

import pytest

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT))

from src.agent_c_validator import Validator  # noqa: E402

pytestmark = pytest.mark.skipif(shutil.which("iverilog") is None, reason="iverilog is not on PATH")

PAIR = ROOT / "data" / "injected" / "Prob058_alwaysblock2__logic_invert__L11.json"
TB = ROOT / "Dataset" / "patched" / "Prob058_alwaysblock2_test.sv"
REF = ROOT / "Dataset" / "patched" / "Prob058_alwaysblock2_ref.sv"


def _validate(tmp_path, code):
    src = tmp_path / "dut.v"
    src.write_text(code, encoding="utf-8")
    return Validator(workdir=tmp_path / "sim").validate(str(src), str(TB), ref_v_path=str(REF))


def test_partial_output_bug_is_fail(tmp_path):
    d = json.loads(PAIR.read_text(encoding="utf-8"))
    r = _validate(tmp_path, d["buggy"])
    assert r.status == "FAIL"
    assert r.mismatches == 219


def test_correct_module_is_pass(tmp_path):
    d = json.loads(PAIR.read_text(encoding="utf-8"))
    r = _validate(tmp_path, d["fixed"])
    assert r.status == "PASS"
    assert r.mismatches == 0


# --- 5 Nov 2026 audit regressions -------------------------------------------

MULTI = ROOT / "data" / "injected" / "Prob155_lemmings4__cmp_flip__L33.json"


def test_fail_feedback_names_the_wrong_outputs(tmp_path):
    """The feedback to Agent B contains per-output hints from the testbench,
    not just 'mismatch detected at time #T'."""
    d = json.loads(MULTI.read_text(encoding="utf-8"))
    src = tmp_path / "dut.v"
    src.write_text(d["buggy"], encoding="utf-8")
    p = ROOT / "Dataset" / "patched"
    r = Validator(workdir=tmp_path / "sim").validate(str(src), str(p / "Prob155_lemmings4_test.sv"), ref_v_path=str(p / "Prob155_lemmings4_ref.sv"))
    assert r.status == "FAIL" and r.mismatches == 103
    joined = "\n".join(r.trace_lines)
    assert "Output 'walk_right' has 40 mismatches" in joined
    assert "Mismatches: 103 in 1003 samples" in joined
    assert len(r.trace_lines) <= 10


def test_compile_error_is_fail_with_message(tmp_path):
    r = _validate(tmp_path, "module TopModule(input in, output out);\n  assign out = in +;\nendmodule\n")
    assert r.status == "FAIL" and r.mismatches is None
    assert r.reason == "iverilog compile failed"
    assert r.trace_lines and "compile error" in r.trace_lines[0]
    assert not any(":/" in t or ":\\" in t for t in r.trace_lines), "absolute paths need not be sent to the model"


def test_simulation_timeout_is_fail_not_crash(tmp_path, monkeypatch):
    import subprocess

    import src.agent_c_validator as vc

    real_run = vc._run

    def fake_run(cmd, cwd, timeout=60):
        if "vvp" in Path(cmd[0]).name.lower():
            raise subprocess.TimeoutExpired(cmd, timeout)
        return real_run(cmd, cwd, timeout)

    monkeypatch.setattr(vc, "_run", fake_run)
    d = json.loads(PAIR.read_text(encoding="utf-8"))
    r = _validate(tmp_path, d["fixed"])
    assert r.status == "FAIL" and r.reason == "simulation timeout"


def test_stale_artifacts_are_not_reused(tmp_path):
    """A second run that fails to compile must not read the first run's log/VCD."""
    d = json.loads(PAIR.read_text(encoding="utf-8"))
    v = Validator(workdir=tmp_path / "sim")
    good = tmp_path / "good.v"
    good.write_text(d["fixed"], encoding="utf-8")
    assert v.validate(str(good), str(TB), ref_v_path=str(REF)).status == "PASS"
    assert (tmp_path / "sim" / "wave.vcd").exists()
    bad = tmp_path / "bad.v"
    bad.write_text("module TopModule(; endmodule\n", encoding="utf-8")
    r = v.validate(str(bad), str(TB), ref_v_path=str(REF))
    assert r.status == "FAIL"
    assert not (tmp_path / "sim" / "wave.vcd").exists()
