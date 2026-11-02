"""Regresi Agent C: PASS hanya kalau ringkasan testbench `Mismatches: 0 in N`.

Sampai 2 Nov 2026 Agent C menganggap PASS bila log memuat "no mismatches".
Pada modul multi-output, testbench mencetak "Output 'x' has no mismatches"
untuk output yang sehat, sehingga kode yang masih salah dinilai PASS.
"""

import json
import shutil
import sys
from pathlib import Path

import pytest

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT))

from src.agent_c_validator import Validator  # noqa: E402

pytestmark = pytest.mark.skipif(shutil.which("iverilog") is None, reason="iverilog tidak ada di PATH")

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
