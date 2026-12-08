"""Phase 8 tooling regression: sample selection and report."""

from __future__ import annotations

import csv
import inspect
import json
import re
import sys
from collections import Counter
from pathlib import Path
from types import SimpleNamespace

import pytest

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT))

from eval import phase8_report as report  # noqa: E402
from eval import statements as stm  # noqa: E402
from scripts import run_pipeline as rp  # noqa: E402
from scripts import select_phase8_miss_pairs as miss  # noqa: E402
from scripts import select_phase8_pairs as sel  # noqa: E402
from src.agent_a_localizer import Localizer, Suspect, body_code_lines  # noqa: E402
from src.agent_b_fixer import FixResult, build_messages, line_guard  # noqa: E402
from src.orchestrator import Orchestrator  # noqa: E402


# --- sample selection -------------------------------------------------------


def test_manifest_on_disk_matches_the_selection_rule():
    """The sample used by the run must be reproducible from the written rules."""
    assert rp.read_manifest(sel.MANIFEST) == [r["name"] for r in sel.select(sel.load_pool())]


def test_sample_respects_every_written_rule():
    pool = sel.load_pool()
    chosen = sel.select(pool)
    assert len(chosen) == 40 and len({r["name"] for r in chosen}) == 40
    assert all(sel.problem_number(r["problem"]) >= 128 for r in chosen), "must be heldout"
    assert not {r["name"] for r in chosen} & sel.USED_PAIRS, "pairs used by earlier runs are forbidden"
    assert max(Counter(r["problem"] for r in chosen).values()) <= 2
    assert {r["operator"] for r in chosen} == {r["operator"] for r in pool}, "all operators represented"


ARCHIVE_RUNS = ("verify_2026-11-05", "verify_2026-11-05_guard", "leak_ablation", "e2e_specfix",
                "gate2", "gate2_stress", "gate2_stress_v2", "compare_cli", "compare_http")


def test_used_pairs_cover_every_heldout_pair_in_earlier_run_records():
    """No heldout pair that AI ever ran before phase 8 may be missed."""
    available = [folder for folder in ARCHIVE_RUNS if (ROOT / "results" / folder).is_dir()]
    if not available:
        pytest.skip("archived v1 result folders are not present in this checkout")
    pattern = re.compile(r"Prob1(?:2[89]|[3-5]\d)_\w+?__\w+?__L\d+")
    seen = set()
    for folder in available:
        for f in (ROOT / "results" / folder).rglob("*"):
            if f.is_file():
                seen |= set(pattern.findall(f.name))
                if f.suffix == ".csv":
                    seen |= set(pattern.findall(f.read_text(encoding="utf-8", errors="ignore")))
    assert seen == sel.USED_PAIRS


def test_selection_never_reads_agent_a_or_run_results():
    """A sample that sees Agent A's ranking could favour one group."""
    src = inspect.getsource(sel)
    for banned in ("agent_a_localizer", "Localizer", "bug_line", "localizer_eval", "batch_summary", "results"):
        assert banned not in src, banned


def test_allocation_is_proportional_with_minimum_one():
    seats = sel.allocate_proportional({"large": 100, "medium": 50, "small": 1}, 30)
    assert sum(seats.values()) == 30
    assert seats["small"] == 1 and seats["large"] > seats["medium"] > seats["small"]


def test_allocation_does_not_cap_mid_sized_operator_at_one_seat():
    """An operator with <=20 pairs still gets a proportional share, unlike GATE 2."""
    assert sel.allocate_proportional({"a": 80, "b": 80, "lemah": 20}, 36)["lemah"] == 4


def test_minimum_seat_does_not_also_collect_leftover_seats():
    """A quota of 0.75 is enough for 1 seat; leftover seats must go to operators still below quota."""
    seats = sel.allocate_proportional({"large": 261, "small": 5, "medium": 0 + 31}, 40)
    assert seats["small"] == 1
    assert sum(seats.values()) == 40


def test_allocation_rejects_too_few_seats():
    with pytest.raises(ValueError):
        sel.allocate_proportional({"a": 1, "b": 1, "c": 1}, 2)


def test_select_fails_loudly_when_cap_makes_it_impossible():
    rows = [{"name": f"p{i}", "problem": "Prob200_x", "operator": "a"} for i in range(5)]
    with pytest.raises(RuntimeError):
        sel.select(rows, n=3, cap=2)


# --- report ----------------------------------------------------------------


def test_bootstrap_is_degenerate_when_all_outcomes_agree():
    assert report.cluster_bootstrap({"a": [True], "b": [True, True]}, reps=200) == (1.0, 1.0)
    assert report.cluster_bootstrap({"a": [False], "b": [False]}, reps=200) == (0.0, 0.0)
    assert report.cluster_bootstrap({}) == (0.0, 0.0)


def test_bootstrap_is_wider_than_wilson_when_problems_are_clustered():
    """Two pairs per problem with twin outcomes: the information is equivalent to half of N."""
    flags = {f"p{i}": [i % 2 == 0, i % 2 == 0] for i in range(20)}
    clo, chi = report.cluster_bootstrap(flags, reps=4000)
    wlo, whi = report.g2.wilson(20, 40)
    assert chi - clo > whi - wlo


def test_bootstrap_is_reproducible():
    flags = {f"p{i}": [i % 3 == 0] for i in range(10)}
    assert report.cluster_bootstrap(flags, reps=300) == report.cluster_bootstrap(flags, reps=300)


def _rec(status="PASS", pass_round=1, suspects=(8,), extra_iters=()):
    return {
        "status": status, "reason": "ok" if status == "PASS" else "max_seconds",
        "pass_round": pass_round, "api_calls": 1, "rollbacks": 0, "elapsed_seconds": 10.0,
        "escalated": pass_round == 2,
        "iterations": [{"iter": 0, "baseline": True}, {"iter": 1, "round": 1, "suspects": list(suspects)}, *extra_iters],
    }


PAIRS = {
    "pass_exact": {"problem": "Prob200_a", "operator": "op_swap", "bug_line": 8},
    "pass_other": {"problem": "Prob200_a", "operator": "op_swap", "bug_line": 8},
    "round2": {"problem": "Prob201_b", "operator": "cmp_flip", "bug_line": 20},
    "exhausted": {"problem": "Prob202_c", "operator": "cmp_flip", "bug_line": 8},
}


def _details():
    recs = {
        "pass_exact": _rec(),
        "pass_other": _rec(),
        "round2": _rec(pass_round=2, extra_iters=[{"iter": 6, "round": 2, "error": "x"}]),
        "exhausted": _rec(status="LIMIT", pass_round=None, extra_iters=[
            {"iter": 2, "round": 1, "error": "opencode run timed out (300s)"},
            {"iter": 3, "round": 1, "error": "line guard rejected: x"},
        ]),
    }
    quality = {
        "pass_exact": {"changed": [8], "touches_bug_line": True, "exact": True},
        "pass_other": {"changed": [9], "touches_bug_line": False, "exact": False},
        "round2": {"changed": [20], "touches_bug_line": True, "exact": True},
    }
    rows = {n: {"bug_rank_A": 1} for n in PAIRS}
    rows["round2"] = {"bug_rank_A": 0}
    return report.detail_rows(list(PAIRS), rows, recs, PAIRS, quality)


def test_round2_pass_never_counts_toward_primary_metrics():
    d = {x["pair"]: x for x in _details()}
    assert d["round2"]["status"] == "PASS"
    assert not d["round2"]["pass_round1"] and not d["round2"]["pass_round1_touching"]


def test_pass_that_misses_the_bug_line_counts_for_m1_only():
    d = {x["pair"]: x for x in _details()}
    assert d["pass_other"]["pass_round1"] and not d["pass_other"]["pass_round1_touching"]
    assert d["pass_exact"]["pass_round1"] and d["pass_exact"]["pass_round1_touching"]


def test_limit_is_a_failure_for_primary_metrics():
    d = {x["pair"]: x for x in _details()}
    assert not d["exhausted"]["pass_round1"] and not d["exhausted"]["pass_round1_touching"]


def test_missing_record_is_counted_as_failure_not_dropped():
    details = report.detail_rows(["exhausted"], {}, {}, PAIRS, {})
    assert details[0]["status"] == "MISSING" and not details[0]["pass_round1"]


def test_only_real_timeouts_are_counted_per_round():
    d = {x["pair"]: x for x in _details()}
    assert d["exhausted"]["timeouts_round1"] == 1 and d["exhausted"]["timeouts_round2"] == 0


def test_guard_reach_uses_the_guard_tolerance():
    assert report.in_guard_reach(_rec(suspects=(9,)), 8)
    assert report.in_guard_reach(_rec(suspects=(7,)), 8)
    assert not report.in_guard_reach(_rec(suspects=(10,)), 8)
    assert not report.in_guard_reach({}, 8)


def test_report_shows_metrics_separately_and_flags_manual_checks():
    text = report.format_report([("G1 runs on its own", True, "ok")], _details(), PAIRS)
    assert "RUN VALID" in text and "V1 runs on its own" in text
    assert "M1 PASS in round 1            : 2/4" in text
    assert "M2 PASS round 1 + bug line   : 1/4" in text
    assert "PASS in round 2 (escalation) : 1/4" in text
    assert "LIMIT before round 2: 1" in text
    assert "pass_other: round 1, bug L8" in text


def test_failed_validity_check_marks_numbers_as_not_quotable():
    text = report.format_report([("G4 re-simulation", False, "x")], _details(), PAIRS)
    assert "RUN NOT VALID" in text


def test_detail_csv_round_trips(tmp_path):
    p = tmp_path / "d.csv"
    report.write_detail(p, _details())
    rows = list(csv.DictReader(p.open(encoding="utf-8")))
    assert [r["pair"] for r in rows] == list(PAIRS)
    assert rows[0]["pass_round1_touching"] == "True"


# --- statement detector (K4) ------------------------------------------------


def _dataset_pair(name):
    return json.loads((ROOT / "data" / "injected" / f"{name}.json").read_text(encoding="utf-8"))


@pytest.mark.parametrize("name,pointed", [
    ("Prob069_truthtable1__op_swap__L10", True),
    ("Prob069_truthtable1__op_swap__L11", True),
    ("Prob069_truthtable1__op_swap__L12", True),
    ("Prob124_rule110__op_swap__L14", False),
    ("Prob124_rule110__op_swap__L15", False),
])
def test_statement_pointed_on_dev_pairs_outside_top10(name, pointed):
    """Manually checked reference: five dev pairs whose bug line is outside the top-10."""
    d = _dataset_pair(name)
    suspects = [s.line for s in Localizer().localize_text(d["buggy"])]
    assert d["bug_line"] not in suspects
    assert stm.statement_pointed(d["buggy"], d["bug_line"], suspects) is pointed


def test_multiline_assign_is_one_statement():
    code = _dataset_pair("Prob069_truthtable1__op_swap__L12")["buggy"]
    assert stm.same_statement_lines(code, 12) == {9, 10, 11, 12}
    assert stm.same_statement_lines(code, 9) == {9, 10, 11, 12}
    assert stm.same_statement_lines(code, 3) == set(range(2, 8)), "single-statement port list"


def test_multiline_nonblocking_ends_at_semicolon_on_its_own_line():
    code = _dataset_pair("Prob124_rule110__op_swap__L14")["buggy"]
    assert stm.same_statement_lines(code, 15) == {13, 14, 15, 16, 17}
    assert 11 not in stm.same_statement_lines(code, 14)


def test_control_header_and_body_are_separate_statements():
    code = "always @(posedge clk)\n  if (a &&\n      b)\n    x <= 1;\n  else\n    x <= 2;\n"
    assert stm.statement_spans(code) == [(1, 1), (2, 3), (4, 4), (5, 5), (6, 6)]


def test_semicolons_inside_for_header_do_not_split():
    assert stm.statement_spans("for (i = 0;\n  i < 3;\n  i = i + 1)\n  x = i;\n") == [(1, 3), (4, 4)]


def test_case_labels_and_blocks():
    code = "case (s)\n  A: x = 1;\n  B: begin\n    x = 2;\n  end\nendcase\n"
    assert stm.statement_spans(code) == [(1, 1), (2, 2), (3, 3), (3, 3), (4, 4), (5, 5), (6, 6)]


def test_at_star_closes_the_always_header():
    assert stm.statement_spans("always @*\n  x = y;\n") == [(1, 1), (2, 2)]


def test_comments_and_strings_cannot_end_a_statement():
    code = 'assign a = b // not; the end\n  /* also; not */ | c;\n$display("x;y");\n'
    assert stm.statement_spans(code) == [(1, 2), (3, 3)]


def test_exact_line_hit_always_counts_as_statement_pointed():
    """The loose definition must not be narrower than the top-10 ranking."""
    loc = Localizer()
    for path in sorted((ROOT / "data" / "injected").glob("*.json"))[:150]:
        d = json.loads(path.read_text(encoding="utf-8"))
        hits = [s.line for s in loc.localize_text(d["buggy"])]
        if d["bug_line"] in hits:
            assert stm.statement_pointed(d["buggy"], d["bug_line"], hits)


def test_every_statement_span_is_well_formed_on_the_whole_dataset():
    for path in (ROOT / "data" / "injected").glob("*.json"):
        d = json.loads(path.read_text(encoding="utf-8"))
        spans = stm.statement_spans(d["buggy"])
        assert all(lo <= hi for lo, hi in spans), path.stem
        assert any(lo <= d["bug_line"] <= hi for lo, hi in spans), path.stem


def test_report_includes_statement_column():
    d = _dataset_pair("Prob069_truthtable1__op_swap__L12")
    pairs = {"x": d}
    rec = _rec(suspects=(9,))
    details = report.detail_rows(["x"], {"x": {"bug_rank_A": 0}}, {"x": rec}, pairs, {})
    assert details[0]["statement_pointed"] is True and details[0]["in_guard_reach"] is False
    assert "pointed" in report.format_report([], details, pairs, title="title")


# --- secondary group (K1) ---------------------------------------------------


def test_miss_manifest_matches_rule_and_is_disjoint_from_main_sample():
    chosen = rp.read_manifest(miss.MANIFEST)
    assert chosen == [r["name"] for r in miss.select_miss(miss.load_miss_pool())]
    assert len(chosen) == 10
    assert not set(chosen) & set(rp.read_manifest(sel.MANIFEST))
    assert not set(chosen) & sel.USED_PAIRS
    loc = Localizer()
    problems = Counter()
    for name in chosen:
        d = _dataset_pair(name)
        problems[d["problem"]] += 1
        assert sel.problem_number(d["problem"]) >= 128
        assert d["bug_line"] not in {s.line for s in loc.localize_text(d["buggy"])}
    assert max(problems.values()) <= 2


# --- mode without Agent A (phase 9) -----------------------------------------


BUGGY_DEMO = "module m(input a, output b);\n  assign b = a;\nendmodule\n"


def test_neutral_prompt_has_no_trace_of_agent_a():
    long_code = "module m(input a, output b);\n" + "".join(f"  wire w{i} = a;\n" for i in range(20)) + "endmodule\n"
    for code in (BUGGY_DEMO, long_code):
        msgs = build_messages("spec", code, body_code_lines(code), neutral=True)
        user = msgs[1]["content"]
        for banned in ("rule=", "confidence", "narrower", "Agent A"):
            assert banned not in user, banned
        assert "Numbered listing of the current code" in user


def test_default_prompt_is_unchanged_by_neutral_mode():
    s = [Suspect(line=2, reason="r", confidence=0.5, rule="R")]
    assert "rule=R, confidence=0.50" in build_messages("spec", BUGGY_DEMO, s)[1]["content"]
    wide = [Suspect(line=i, reason="", confidence=0.1, rule="WIDE") for i in range(1, 13)]
    assert "A narrower suspect list did not lead to a fix" in build_messages("spec", BUGGY_DEMO, wide)[1]["content"]


class _ForbiddenLocalizer:
    def localize_text(self, _t):
        raise AssertionError("Agent A must not be called")

    localize_wide = localize_text


class _RecordingFixer:
    max_retries = 0

    def __init__(self):
        self.suspects = []

    def fix(self, code, suspects, spec="", trace_feedback=None, history=None):
        self.suspects.append(list(suspects))
        return FixResult(candidate=None, error="x", attempts=1)


class _FailValidator:
    def validate(self, *_a, **_k):
        return SimpleNamespace(status="FAIL", mismatches=3, first_divergence=1, trace_lines=[], reason="")


def test_orchestrator_without_agent_a_uses_all_lines_in_order_and_one_round(tmp_path):
    fixer = _RecordingFixer()
    orch = Orchestrator(results_dir=str(tmp_path / "r"), work_dir=str(tmp_path / "w"), use_localizer=False,
                        escalate=True, max_iters=3, fixer_factory=lambda: fixer,
                        localizer=_ForbiddenLocalizer(), validator=_FailValidator(), tb_checker=lambda: [])
    rec = orch.run(BUGGY_DEMO, "tb.sv", key="k")
    assert fixer.suspects == [body_code_lines(BUGGY_DEMO)] * 3
    assert rec["status"] == "FAIL" and rec["escalated"] is False and rec["use_localizer"] is False
    assert {it["round"] for it in rec["iterations"]} == {1}


def test_orchestrator_default_factory_sets_neutral_prompt(tmp_path):
    orch = Orchestrator(results_dir=str(tmp_path / "a"), work_dir=str(tmp_path / "w"), use_localizer=False, tb_checker=lambda: [])
    assert orch.fixer_factory().neutral_suspects is True
    orch = Orchestrator(results_dir=str(tmp_path / "b"), work_dir=str(tmp_path / "w"), tb_checker=lambda: [])
    assert orch.fixer_factory().neutral_suspects is False and orch.use_localizer is True


def test_answer_key_fits_guard_and_bug_line_is_reachable_without_agent_a():
    """Otherwise phase 9 can never succeed on that pair and the comparison is biased."""
    for path in (ROOT / "data" / "injected").glob("*.json"):
        d = json.loads(path.read_text(encoding="utf-8"))
        assert line_guard(d["buggy"], d["fixed"], body_code_lines(d["buggy"]))[0], path.stem
