"""Testbench lock regression (`tools/tb_guard.py`)."""

import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT))

from tools import tb_guard  # noqa: E402


def _setup(tmp_path, monkeypatch):
    d = tmp_path / "patched"
    d.mkdir()
    (d / "Prob001_zero_test.sv").write_text("module tb; endmodule\n", encoding="utf-8")
    (d / "Prob001_zero_ref.sv").write_text("module RefModule; endmodule\n", encoding="utf-8")
    monkeypatch.setattr(tb_guard, "TB_DIR", d)
    monkeypatch.setattr(tb_guard, "HASH_FILE", tmp_path / "hashes.json")
    tb_guard.snapshot()
    return d


def test_clean_state_passes(tmp_path, monkeypatch):
    _setup(tmp_path, monkeypatch)
    assert tb_guard.verify() == []


def test_modified_testbench_detected(tmp_path, monkeypatch):
    d = _setup(tmp_path, monkeypatch)
    (d / "Prob001_zero_test.sv").write_text("module tb; /* cheat */ endmodule\n", encoding="utf-8")
    assert tb_guard.verify() == ["Prob001_zero_test.sv (modified)"]


def test_modified_reference_detected(tmp_path, monkeypatch):
    d = _setup(tmp_path, monkeypatch)
    (d / "Prob001_zero_ref.sv").write_text("module RefModule; /* cheat */ endmodule\n", encoding="utf-8")
    assert tb_guard.verify() == ["Prob001_zero_ref.sv (modified)"]


def test_real_snapshot_covers_tests_and_refs():
    import json

    saved = json.loads(tb_guard.HASH_FILE.read_text(encoding="utf-8"))
    assert sum(n.endswith("_test.sv") for n in saved) == 156
    assert sum(n.endswith("_ref.sv") for n in saved) == 156
