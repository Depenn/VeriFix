"""GATE 2 tooling regression: sample selection, batch driver, report."""

from __future__ import annotations

import csv
import json
import sys
from pathlib import Path

import pytest

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT))

from eval import gate2_report as report  # noqa: E402
from scripts import run_pipeline as rp  # noqa: E402
from scripts import select_gate2_pairs as sel  # noqa: E402

PAIR = "Prob012_xnorgate__logic_invert__L8"


# --- sample selection -------------------------------------------------------


def test_manifest_on_disk_matches_the_selection_rule():
    """The sample used by the run must be reproducible from the written rules."""
    rows = sel.load_dev()
    assert rp.read_manifest(ROOT / "eval" / "gate2_pairs.txt") == [r["name"] for r in sel.select_main(rows)]
    assert rp.read_manifest(ROOT / "eval" / "gate2_stress_pairs.txt") == [r["name"] for r in sel.out_of_guard_reach(rows)]


def test_main_sample_is_30_distinct_dev_problems_covering_all_operators():
    rows = sel.load_dev()
    chosen = sel.select_main(rows)
    assert len(chosen) == 30
    assert len({r["problem"] for r in chosen}) == 30
    assert {r["operator"] for r in chosen} == {r["operator"] for r in rows}
    assert all(int(r["problem"][4:7]) <= 127 for r in chosen), "heldout harus tetap utuh"


def test_allocation_sums_to_n():
    assert sum(sel.allocate({"a": 100, "b": 50, "c": 3}, 30).values()) == 30


# --- batch driver -----------------------------------------------------------


def test_manifest_ignores_comments_and_blank_lines(tmp_path):
    p = tmp_path / "m.txt"
    p.write_text("# judul\n\nA\nB  # catatan\n", encoding="utf-8")
    assert rp.read_manifest(p) == ["A", "B"]


def _write(path, rows):
    with path.open("w", newline="", encoding="utf-8") as f:
        w = csv.DictWriter(f, fieldnames=rp.FIELDS, extrasaction="ignore")
        w.writeheader()
        w.writerows(rows)


def test_resume_retries_errors_and_outages_but_keeps_final_results(tmp_path):
    p = tmp_path / "s.csv"
    _write(p, [
        {"pair": "ok", "status": "PASS", "reason": "ok", "passed": True},
        {"pair": "gagal", "status": "FAIL", "reason": "max_iters", "passed": False},
        {"pair": "crash", "status": "ERROR", "reason": "x", "passed": False},
        {"pair": "mati", "status": "LIMIT", "reason": "api_unavailable", "passed": False},
    ])
    done = rp.load_done_rows(p)
    assert [r["pair"] for r in done] == ["ok", "gagal"]
    assert done[0]["passed"] is True and done[1]["passed"] is False


class FakeOrch:
    """Records the pairs that are run; `down` simulates the service being dead."""

    ran = []
    down = set()

    def __init__(self, **_kw):
        pass

    def run(self, key="", **_kw):
        FakeOrch.ran.append(key)
        outage = key in FakeOrch.down
        return {
            "status": "LIMIT" if outage else "PASS",
            "reason": "api_unavailable" if outage else "ok",
            "passed": not outage,
            "api_calls": 3 if outage else 1,
            "iterations": [{"iter": 0}],
            "rollbacks": 0,
            "elapsed_seconds": 1.0,
        }


def _run_main(monkeypatch, tmp_path, names, *extra):
    manifest = tmp_path / "m.txt"
    manifest.write_text("\n".join(names) + "\n", encoding="utf-8")
    monkeypatch.setattr(rp, "Orchestrator", FakeOrch)
    monkeypatch.setattr(sys, "argv", ["x", "--pairs-file", str(manifest), "--out", str(tmp_path / "out"), "--work", str(tmp_path / "w"), *extra])
    rp.main()


def test_outage_stops_batch_and_resume_finishes_it(monkeypatch, tmp_path):
    names = [PAIR, "Prob028_m2014_q4a__if_negate__L9", "Prob010_mt2015_q4a__op_swap__L8"]
    FakeOrch.ran, FakeOrch.down = [], {names[1]}
    with pytest.raises(SystemExit) as e:
        _run_main(monkeypatch, tmp_path, names)
    assert e.value.code == 3
    assert FakeOrch.ran == names[:2], "pasangan sesudah layanan mati tidak boleh dijalankan"

    FakeOrch.ran, FakeOrch.down = [], set()
    _run_main(monkeypatch, tmp_path, names, "--resume")
    assert FakeOrch.ran == names[1:], "yang sudah PASS dilewati, yang kena gangguan diulang"
    rows = list(csv.DictReader((tmp_path / "out" / "batch_summary.csv").open(encoding="utf-8")))
    assert sorted(r["pair"] for r in rows) == sorted(names)
    assert all(r["status"] == "PASS" for r in rows)


# --- report ----------------------------------------------------------------


def test_wilson_interval():
    lo, hi = report.wilson(15, 30)
    assert lo == pytest.approx(0.332, abs=0.002) and hi == pytest.approx(0.668, abs=0.002)
    assert report.wilson(30, 30)[1] == 1.0 and report.wilson(30, 30)[0] < 1.0
    assert report.wilson(0, 0) == (0.0, 0.0)


def _pair():
    return json.loads((ROOT / "data" / "injected" / f"{PAIR}.json").read_text(encoding="utf-8"))


def test_patch_quality_recognises_the_exact_fix():
    d = _pair()
    q = report.patch_quality(d, d["fixed"])
    assert q["exact"] and q["touches_bug_line"] and q["changed"] == [d["bug_line"]]


def _fake_run(tmp_path, candidate_text, status="PASS", reason="ok"):
    out = tmp_path / "out"
    out.mkdir()
    cand = tmp_path / "cand.v"
    cand.write_text(candidate_text, encoding="utf-8")
    rec = {"status": status, "reason": reason, "api_calls": 1, "elapsed_seconds": 1.0, "rollbacks": 0,
           "best_candidate_path": str(cand), "pass_round": 1,
           "iterations": [{"iter": 0, "baseline": True}, {"iter": 1, "round": 1}]}
    (out / f"orch_{PAIR}.json").write_text(json.dumps(rec), encoding="utf-8")
    _write(out / "batch_summary.csv", [{"pair": PAIR, "status": status, "reason": reason, "passed": status == "PASS", "api_calls": 1, "bug_rank_A": 1}])
    return out


def _checks(out, replay=None):
    return {c[0][:2]: c for c in report.evaluate(out, [PAIR], replay, check_guard=lambda: [])[0]}


def test_true_fix_passes_resimulation(tmp_path):
    assert _checks(_fake_run(tmp_path, _pair()["fixed"]))["G4"][1] is True


def test_recorded_pass_with_buggy_code_fails_resimulation(tmp_path):
    """G4 must catch a recorded PASS that did not actually pass the simulator."""
    assert _checks(_fake_run(tmp_path, _pair()["buggy"]))["G4"][1] is False


def test_outage_fails_g1(tmp_path):
    out = _fake_run(tmp_path, _pair()["fixed"], status="LIMIT", reason="api_unavailable")
    assert _checks(out)["G1"][1] is False


def test_tampering_fails_g2(tmp_path):
    out = _fake_run(tmp_path, _pair()["fixed"])
    checks = report.evaluate(out, [PAIR], None, check_guard=lambda: ["x_test.sv (modified)"])[0]
    assert next(c for c in checks if c[0].startswith("G2"))[1] is False


def test_replay_requires_zero_api_calls(tmp_path):
    out = _fake_run(tmp_path, _pair()["fixed"])
    assert _checks(out)["G5"][1] is False, "replay yang belum dijalankan tidak boleh lulus"
    rep = tmp_path / "rep"
    rep.mkdir()
    _write(rep / "batch_summary.csv", [{"pair": PAIR, "status": "PASS", "api_calls": 2}])
    assert _checks(out, rep)["G5"][1] is False
    _write(rep / "batch_summary.csv", [{"pair": PAIR, "status": "PASS", "api_calls": 0}])
    assert _checks(out, rep)["G5"][1] is True
