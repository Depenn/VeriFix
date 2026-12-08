# F7 — Report and Demo: Plan

> Semester-1 report and slides (F7a) and the semester-2 FPGA demo plan (F7b). Status: active (7 December 2026).

> This file preserves the pre-registered plan and records the remaining work. The rules were committed before the run; do not rewrite them after the fact.

> "Frozen" in this plan means the experimental freeze at run time; the file freeze was lifted on 2026-12-07.

## F7: Report and Demo (plan)

Written 27 November 2026, after F6 finished and before the report or demo was made.

## Project timeline (user correction, 27 Nov)

- The project runs **two semesters**. Current position: semester 1, after midterm,
  approaching the final term.
- The project **does not have to finish** in the semester 1 final term.
- **Demo:** semester 2 final term, ±early June 2027.
- The project should finish ±May 2027, in time for the final presentation and
  real-time demo.
- The old estimate “finish ±20 Dec 2026” (FACTS §7) **no longer applies**.

Therefore F7 is split in two.

| Part | Content | Deadline |
|---|---|---|
| **F7a** | **Semester 1** report + slides (English, free format): F0–F6 results | Semester 1 final term (±20 Dec 2026) |
| **F7b** | FPGA emergency-brake demo (before vs after VeriFix) + final report and slides | Semester 2: finish ±May 2027, demo ±early June 2027 |

Semester 2 research (Blueprint §12 Horizon 2, or an F6 extension) is **not decided**.
This is a user decision, discussed after F7a. It also determines whether the F6
numbers remain final or whether there is a follow-up experiment.

## F7a: semester 1 report and slides

**User decision:** written report + slides, **English**, free format.

### Rules

- Every number comes from result files through scripts, with the reproduction
  command in the appendix. No number is copied by hand (Blueprint §8 rule 6).
- Numbers follow `VERIFIX-FACTS.md`. Official F6 numbers =
  `results/v3/f6_*/f6_report.json`.
- The judge robustness test (without a wall-clock limit) is reported **separately**
  as a robustness analysis (user decision 27 Nov).
- **Paper citations:** §8 rule 7 requires every citation to be checked against the
  original PDF. PDFs are downloaded from public sources (arXiv etc.) and every
  quoted number is matched. A paper whose PDF cannot be obtained is not quoted with
  numbers.
- Claim language follows the F6 results (`Documentation/F6/Done.md`):
  - K3 vs K1: “not detected”, not “proven zero”.
  - K4 vs K1: “consistent direction, significant in one tier, does not pass
    correction”.
- Negative results are still written. The Blueprint §3 thesis (“evidence-based
  localization restores the ability”) is **not supported** by K3. What is weakly
  supported is the value of a correct location (K4).

### RQ answers (Blueprint §3) to report

| RQ | Source | Status |
|---|---|---|
| RQ1 dilution curve | F6 Core, K0/K1/K3/K4 × S/X150/X400 | available. The prediction “difference ≥15 points at 400 lines” is **wrong** for K3 (+2.5); for K4 +12.5 |
| RQ2 localization vs regex, new operators | F3 heldout + top-1 in F6 (Core 24/40, Tier O 12/30, Tier R 14/16) | available. The prediction “evidence-based does not fall on new operators” is **partly wrong** |
| RQ3 false passes | F6: 5/402 PASS + robustness test | available, plus robustness test |
| RQ4 cost | tokens, replies, seconds from `f6_report.json` | available. The prediction “input tokens fall ≥50% at long tiers” is checked against F6 (K3 is not cheaper because the prompt stays the full module, F4 decision) |

### Figures (made by `scripts/f7_figures.py`, from `f6_report.json`)

1. **Dilution curve** (main figure): % correct vs tier (S, X150, X400), one line per
   condition, with Wilson intervals.
2. K3−K1 and K4−K1 differences per tier, with cluster bootstrap intervals.
3. Agent A localization: top-1 contains the bug (Core, Tier O, Tier R) + F3 heldout
   vs the direct-writer heuristic 44.4%.
4. Tier O and Tier R (exploratory).
5. Cost: replies and input tokens per condition × tier.

### Report outline (English)

1. Introduction and problem.
2. Related work (checked against PDFs).
3. System:
   - Agent A, B, C, orchestrator, guard v2, edit format.
   - This includes a short v1 → audit → v3 story.
4. Benchmark:
   - Tier S, X150, X400, O, R.
   - Freeze + hashes.
   - Leakage prevented.
5. Experimental design: K0–K4 conditions, correct metric, statistics, pre-registration
   rules.
6. Results:
   - RQ1–RQ4.
   - Judge robustness test.
7. Threats to validity / limitations (FACTS §9).
8. Plan for semester 2.
9. Appendix: reproduction commands, frozen commits, file list.

### Slides

Built from `VERIFIX-FACTS.md` and the F6 results, in English. The final deck shape is
decided when it is built.

## F7b: FPGA demo (semester 2)

**User decision:** FPGA demo, buggy code (before VeriFix) vs correct code (after
VeriFix), using an emergency-brake example. The board model is **not known** (it
belongs to the lecturer).

### Separate from the benchmark

- The demo design lives in its own `demo/brake/` folder, separate from `data/` and
  all F6 manifests. It is **not** counted as an experimental number.
- The demo bug is planted by us, so the demo is **not additional evidence** for the
  research. This is stated during the demo.
- A real car brake is usually not an FPGA. It is presented as a simple example.

### Order

1. **Correct design** `brake_ref.sv`: distance + speed inputs (switches), brake/warning
   outputs (LED/7-segment). Plus a natural-language spec and a testbench, **written
   before the bug is chosen**.
2. **One-line bug** chosen and committed before VeriFix is run. Example: inverted
   comparison, so the brake does not activate when too close.
3. **VeriFix is run** under K3 (Agent A + ladder), same model as F6, through DGX. All
   inputs and outputs are stored. The result is reported as is, including failure.
4. **Simulation** before/after (Icarus) + final judge.
5. **Generic synthesis** with Yosys (`synth`) to ensure the design is synthesizable.
   This does not depend on the board.
6. **After the board model is known:** top-level wrapper (board switches/LEDs/clock),
   constraint file, and bitstream (Vivado/Quartus/nextpnr depending on the board).
   Test on the board.
7. **Real-time demo:** two bitstreams (buggy and VeriFix result), or one selector
   switch. Plus a recorded video backup if the board has problems.

### What the user must check

- The lecturer’s FPGA board model and how to borrow it.
- The toolchain required by that board (Vivado/Quartus can be heavy for a
  thin-and-light laptop).

## What is next

- F7a: finish the English semester-1 report, slides, and defense Q&A by the semester-1 final term (±20 December 2026).
- Check every number in the report against `VERIFIX-FACTS.md`; tables and figures are generated by `scripts/f7_tables.py` and `scripts/f7_figures.py`.
- F7b: semester-2 FPGA emergency-brake demo (before vs after VeriFix), finish ±May 2027 and demo ±early June 2027. Semester-2 research is not decided yet.
