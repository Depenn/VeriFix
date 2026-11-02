"""Uji Orchestrator Minggu 6.

Unit (tanpa API, memakai stub Fixer/Validator/Localizer):
  - urutan skor rollback
  - rollback: kandidat lebih buruk ditolak, lebih baik diterima
  - batas keras: max_iters, max_seconds, max_api_calls
  - anti-curang: testbench berubah -> TAMPERED

E2E mini (API nyata, 3 pasangan): `python scripts/test_orchestrator.py --e2e`
  - Prob012_xnorgate__logic_invert__L8  (replay cache Week 5 = 0 kuota)
  - Prob028_m2014_q4a__if_negate__L9
  - Prob010_mt2015_q4a__op_swap__L8
"""

from __future__ import annotations

import json
import sys
from pathlib import Path
from types import SimpleNamespace

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT))

from src.agent_b_fixer import FixResult  # noqa: E402
from src.agent_c_validator import ValidationResult  # noqa: E402
from src.orchestrator import Orchestrator, score_result  # noqa: E402

T_RESULTS = ROOT / "work" / "_t_orch_results"
T_WORK = ROOT / "work" / "_t_orch_work"


# ---------------------------------------------------------------------------
# Stub
# ---------------------------------------------------------------------------


class StubFixer:
    """Mengembalikan FixResult sesuai skrip list per panggilan."""

    def __init__(self, script):
        self.script = list(script)
        self.i = 0

    def fix(self, code, suspects, spec="", trace_feedback=None):
        item = self.script[min(self.i, len(self.script) - 1)]
        self.i += 1
        if callable(item):
            item = item(self.i)
        return FixResult(**item)


class StubValidator:
    """Mengembalikan ValidationResult sesuai skrip list per panggilan.

    Panggilan ke-1 = baseline (validasi buggy)."""

    def __init__(self, script):
        self.script = list(script)
        self.i = 0

    def validate(self, *a, **k):
        item = self.script[min(self.i, len(self.script) - 1)]
        self.i += 1
        if callable(item):
            item = item(self.i)
        return ValidationResult(**item)


class SeqCheck:
    def __init__(self, seq):
        self.seq = list(seq)
        self.i = 0

    def __call__(self):
        v = self.seq[self.i] if self.i < len(self.seq) else self.seq[-1]
        self.i += 1
        return v


def mk_orch(key: str, fixer_script, valid_script, **kw) -> Orchestrator:
    kw.setdefault("results_dir", str(T_RESULTS))
    kw.setdefault("work_dir", str(T_WORK / key))
    kw.setdefault("fixer_factory", lambda: StubFixer(fixer_script))
    kw.setdefault("validator", StubValidator(valid_script))
    kw.setdefault("tb_checker", lambda: [])
    return Orchestrator(**kw)


# ---------------------------------------------------------------------------
# Unit: scoring
# ---------------------------------------------------------------------------


def test_score_ordering():
    def v(status, mismatches=None, div=None):
        return ValidationResult(status=status, mismatch=status != "PASS", mismatches=mismatches, first_divergence=div)

    assert score_result(v("PASS")) < score_result(v("FAIL", mismatches=3))
    assert score_result(v("FAIL", mismatches=3)) < score_result(v("FAIL", mismatches=10))
    assert score_result(v("FAIL", mismatches=10)) < score_result(v("FAIL"))  # compile-error terburuk
    assert score_result(v("FAIL", mismatches=5, div=100)) < score_result(v("FAIL", mismatches=5, div=40))
    print("test_score_ordering OK")


# ---------------------------------------------------------------------------
# Unit: rollback
# ---------------------------------------------------------------------------


def test_rollback_accept_and_reject():
    buggy = "module m;\n  assign y = a & b;\nendmodule\n"
    # validasi baseline: buggy -> FAIL mismatches=5
    # iter1: kandidat lebih buruk (mismatches=9)  -> ROLLBACK
    # iter2: kandidat lebih baik  (mismatches=2)  -> diterima
    # iter3: kandidat PASS                        -> selesai
    fixer_script = [
        {"candidate": "module m;\n  assign y = a | b;\nendmodule\n", "guard_ok": True, "changed_lines": [2], "cached": False, "cache_key": "k1"},
        {"candidate": "module m;\n  assign y = a & b;\nendmodule\n", "guard_ok": True, "changed_lines": [], "cached": False, "cache_key": "k2"},  # no-op = skor sama -> reject
        {"candidate": "module m;\n  assign y = a & b;\nendmodule\n", "guard_ok": True, "changed_lines": [2], "cached": False, "cache_key": "k3"},
    ]
    valid_script = [
        {"status": "FAIL", "mismatch": True, "mismatches": 5, "first_divergence": 20, "trace_lines": ["mismatch at #20"]},  # baseline
        {"status": "FAIL", "mismatch": True, "mismatches": 9, "first_divergence": 12, "trace_lines": ["mismatch at #12"]},  # iter1 (lebih buruk)
        {"status": "FAIL", "mismatch": True, "mismatches": 2, "first_divergence": 45, "trace_lines": ["mismatch at #45"]},  # iter2 (lebih baik)
        {"status": "PASS", "mismatch": False, "mismatches": 0, "trace_lines": []},                                       # iter3
    ]
    orch = mk_orch("t_roll", fixer_script, valid_script, max_iters=5, max_api_calls=5)
    rec = orch.run(buggy, "tb.sv", ref_path="ref.sv", problem_id="m", key="t_roll")
    assert rec["status"] == "PASS", rec
    iters = rec["iterations"]
    flags = [(r["iter"], r["accepted"], r.get("status"), r.get("mismatches")) for r in iters]
    # iter1 diterima? NO (rollback); iter2 diterima; iter3 diterima & PASS
    assert flags == [
        (0, False, "FAIL", 5),
        (1, False, "FAIL", 9),
        (2, True, "FAIL", 2),
        (3, True, "PASS", 0),
    ], flags
    assert rec["rollbacks"] == 1, rec["rollbacks"]
    assert rec["api_calls"] == 3, rec["api_calls"]
    print("test_rollback_accept_and_reject OK", flags)


# ---------------------------------------------------------------------------
# Unit: batas keras
# ---------------------------------------------------------------------------


def test_hard_limit_iters():
    fixer = [{"candidate": None, "error": "model returned the file unchanged (no-op)", "guard_ok": False, "cached": False}]
    valid = [{"status": "FAIL", "mismatch": True, "mismatches": 5, "first_divergence": 20, "trace_lines": ["m"]}]
    orch = mk_orch("t_iters", fixer, valid, max_iters=2, max_api_calls=10)
    rec = orch.run("m;\nendmodule\n", "tb.sv", key="t_iters")
    assert rec["status"] == "FAIL" and rec["reason"] == "max_iters", rec
    assert len(rec["iterations"]) == 1 + 2  # baseline + 2 iterasi
    assert rec["api_calls"] == 2
    print("test_hard_limit_iters OK")


def test_hard_limit_api():
    fixer = [
        {"candidate": "module m;\n  assign y = a;\nendmodule\n", "guard_ok": True, "changed_lines": [2], "cached": False},
        {"candidate": "module m;\n  assign y = a;\nendmodule\n", "guard_ok": True, "changed_lines": [2], "cached": False},
    ]
    valid = [{"status": "FAIL", "mismatch": True, "mismatches": 3, "trace_lines": ["m"]}]  # baseline & iter2 selalu lebih buruk
    orch = mk_orch("t_api", fixer, valid, max_iters=5, max_api_calls=1)
    rec = orch.run("module m;\n  assign y = b;\nendmodule\n", "tb.sv", key="t_api")
    assert rec["status"] == "LIMIT" and rec["reason"] == "max_api_calls", rec
    assert rec["api_calls"] == 1
    print("test_hard_limit_api OK")


def test_hard_limit_time():
    fixer = [{"candidate": "module m;\n  assign y = a;\nendmodule\n", "guard_ok": True, "changed_lines": [2], "cached": False}]
    valid = [{"status": "FAIL", "mismatch": True, "mismatches": 3, "trace_lines": ["m"]}]
    orch = mk_orch("t_time", fixer, valid, max_iters=5, max_seconds=0)
    rec = orch.run("module m;\n  assign y = b;\nendmodule\n", "tb.sv", key="t_time")
    assert rec["status"] == "LIMIT" and rec["reason"] == "max_seconds", rec
    print("test_hard_limit_time OK")


# ---------------------------------------------------------------------------
# Unit: anti-curang
# ---------------------------------------------------------------------------


def test_tampered_before_pipeline():
    buggy = "module m;\n  assign y = a;\nendmodule\n"
    orch = Orchestrator(
        results_dir=str(T_RESULTS), work_dir=str(T_WORK / "t_tam"),
        tb_checker=lambda: ["Prob001_zero_test.sv (modified)"],
        validator=StubValidator([{"status": "FAIL", "mismatch": True, "mismatches": 3}]),
    )
    rec = orch.run(buggy, "tb.sv", key="t_tam")
    assert rec["status"] == "TAMPERED", rec
    assert rec["api_calls"] == 0
    print("test_tampered_before_pipeline OK")


def test_baseline_pass():
    fixer = []
    valid = [{"status": "PASS", "mismatch": False, "mismatches": 0, "trace_lines": []}]
    orch = mk_orch("t_basepass", fixer, valid, max_iters=3)
    rec = orch.run("module m;\n  assign y = a;\nendmodule\n", "tb.sv", key="t_basepass")
    assert rec["status"] == "PASS" and rec["reason"] == "baseline already passes", rec
    assert rec["api_calls"] == 0
    print("test_baseline_pass OK")


def unit_all():
    test_score_ordering()
    test_rollback_accept_and_reject()
    test_hard_limit_iters()
    test_hard_limit_api()
    test_hard_limit_time()
    test_tampered_before_pipeline()
    test_baseline_pass()
    print("\nUNIT ORCHESTRATOR: ALL PASS")


# ---------------------------------------------------------------------------
# E2E mini (API nyata)
# ---------------------------------------------------------------------------

E2E_PAIRS = [
    "Prob012_xnorgate__logic_invert__L8",  # replay cache Week 5 -> 0 kuota
    "Prob028_m2014_q4a__if_negate__L9",
    "Prob010_mt2015_q4a__op_swap__L8",
]


def e2e():
    from scripts.run_pipeline import run_pair  # noqa
    import scripts.run_pipeline as rp
    rp.ROOT = ROOT
    orch = Orchestrator(results_dir=str(ROOT / "results"), work_dir=str(ROOT / "work" / "orch"))
    for name in E2E_PAIRS:
        print(f"\n===== E2E {name} =====", flush=True)
        rec = rp.run_pair(orch, name)
        print(f"-> {name}: {rec['status']} reason={rec['reason']} api={rec['api_calls']} iters={len(rec['iterations'])} rollback={rec['rollbacks']} elapsed={rec['elapsed_seconds']}s", flush=True)
        for it in rec["iterations"]:
            if it["iter"] == 0:
                continue
            print(f"   iter{it['iter']:02d} status={it.get('status')} mism={it.get('mismatches')} div={it.get('first_divergence')} cached={it.get('cached')} accepted={it.get('accepted')} err={it.get('error')}", flush=True)
    print("\nE2E ORCHESTRATOR DONE")


if __name__ == "__main__":
    if "--e2e" in sys.argv:
        e2e()
    else:
        unit_all()