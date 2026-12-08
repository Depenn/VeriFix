# F7 — Report and Demo: Done

> Semester-1 report and slides (F7a) and the semester-2 FPGA demo plan (F7b). Status: active (7 December 2026).

> `VERIFIX-FACTS.md` is the only number source. This file records the phase; it does not replace FACTS.

## VeriFix: Does Locating the Bug First Help an LLM Repair Verilog?

**Semester 1 progress report, DRAFT (27 November 2026; updated 1 December 2026)**

> Numbers in this draft come from the tables in `Documentation/F7/tables/`, which `scripts/f7_tables.py` generates from result files. Figures come from `scripts/f7_figures.py`. Commands are listed in Appendix A.
>
> Paper numbers are limited to those checked against the original PDFs (`Documentation/F7/Done.md`).
>
> Section 6.7 (judge robustness check) is partially complete: Tier O was re-judged on 1 Dec 2026; Core and Tier R are still pending.

---

## Abstract

LLMs can write Verilog, but repairing existing code is a different task. The model must find the faulty line in a module it did not write, then change only what is wrong.

**Approach.** VeriFix splits repair into three steps:
- **Agent A** locates the bug from simulation evidence.
- **Agent B**, an LLM, edits a small region under a strict edit format.
- **Agent C** validates the result in simulation.

A separate final judge (fresh random stimulus plus Yosys formal equivalence) decides whether a passing repair is actually *correct*.

**Experiment.** All rules were registered before the run.
- Benchmark: 40 held-out bugs from VerilogEval v2, each placed in three module lengths (median 38, 171 and 443 lines).
- Four conditions: regenerate from spec (K0), no location (K1), Agent A location with an escalation ladder (K3), and oracle location (K4).
- Model: a local 27B model (Qwen3.8, temperature 0).

**Results.**
- Correct-repair rates fall with module length in every condition. K1 goes from 90.0% to 70.0% to 67.5%.
- Our localizer (K3) did not produce a detectable gain over no location: +0.0, +5.0 and +2.5 points, all McNemar p ≥ 0.6.
- Oracle location (K4) was better in all three tiers (+7.5, +20.0, +12.5 points). Only the 150-line tier reached p < 0.05 (p = 0.0215), and none survive a multiple-comparison correction.
- Regenerating the module from its specification was much worse than editing it (62.5% vs 90.0%).

**Takeaway.** The data point to the *quality of the location* as the bottleneck. Agent A's first region contained the bug in only 60% of runs.

---

## 1. Problem

Hardware debugging is expensive, and LLM-generated fixes have two common failure modes:
- the patch changes far more than necessary;
- the patch passes the given testbench but is not functionally correct.

**Prior work** frames the problem as follows. All numbers below were checked against the PDFs.
- **CirFix** (Ahmad et al., ASPLOS 2022) repaired 16 of 32 defect scenarios correctly. The defects were planted by three hardware experts, and the tool produced *plausible* (testbench-passing) repairs for 21 of the 32.
- **ARSP** (arXiv 2508.16517) found that 142 of 145 bugs (97.9%; 42 buggy modules from the MEIC benchmark and a proprietary industrial dataset) lie entirely within one semantic code fragment, with a median fragment size of 34 lines. A small, well-placed edit should therefore usually suffice.
- **ChipV-RTL** (arXiv 2602.00704) reports that exploiting information locality cut the context its agents needed by 54.8–70.8% on IP-level *generation*. That is a generation task, not repair, so it is not directly comparable to our numbers.

**Research question.** *Does telling the LLM where the bug is help it repair Verilog, and does that help grow as modules get longer?* It is broken down into four sub-questions (Section 5.3).

## 2. History: version 1 and the audit (short)

**Version 1** (October–November 2026) ran a regex localizer, a cloud LLM accessed through a CLI, and a single testbench.

**The pre-experiment audit** found three validity problems before any result was reported:
1. the specification leaked the answer to the fixer;
2. the localizer had been tuned on the data it was evaluated on;
3. the validator accepted false passes on multi-output modules (221/737 pairs).

All three were fixed. A later audit found that the CLI agent could read answer-key files through its own tools. As a result, **no version-1 repair numbers are used in this report.**

In November 2026 the project moved to **Blueprint v3**:
- a local model with fixed seed and temperature;
- an evidence-based localizer;
- a stricter edit format;
- a separate final judge;
- long-module tiers;
- pre-registered experiments with frozen code.

## 3. System (v3)

### 3.1 Agent A: evidence-based localization

The input is only the buggy code and the simulation log. Agent A never sees the reference, the answer key or the mutation operator.

1. **Cone.** Starting from the outputs that mismatch in the log, it traces backwards through assignments to find every code fragment that can drive them (the *cone*).
2. **Ranking.** Fragments inside the cone are scored with an Ochiai-style suspiciousness term plus a distance term.
3. **Tuning and freeze.** Tuned on 386 development pairs only, then frozen (commit `50072b9`) before any held-out data was touched.

### 3.2 Agent B: constrained editing

The LLM answers with line-numbered edit blocks (`EDIT a-b / OLD / NEW / END`):
- the OLD text must match the file;
- the edit must stay inside the allowed region;
- at most 5 lines may change per reply ("guard v2");
- adding statements is allowed.

Replies that break these rules are rejected and still consume budget.

The prompt contains the full numbered module, the specification and the simulator feedback. **Location only changes which lines may be edited, not what the model sees.** This was a design decision in F4.

### 3.3 Agent C and the repair loop

- **Agent C** runs Icarus Verilog 13.0 and returns pass/fail, the mismatch count, and which outputs failed.
- **The loop** keeps the best candidate, rolls back worse ones, and stops at PASS or after 5 replies.
- **Anti-tamper:** testbench and reference hashes are checked before and after every call.
- **Service errors** (HTTP errors, timeouts) do not consume budget. After 3 in a row the run is marked `LIMIT` and resumed later.

### 3.4 K3 escalation ladder

Agent A's top fragment is not always right, so K3 widens the editable region as replies are used up:

| Reply | Editable region |
|---|---|
| 1–2 | top-1 fragment |
| 3 | top-3 fragments |
| 4 | whole cone |
| 5 | whole module |

**Ladder variant test.** A variant (K3v2) that expands the region on demand was tested on 40 fresh development pairs. It lost 0:2 to this ladder, so the simple ladder was frozen (commit `2034914`) and the variant is reported as a negative result.

### 3.5 Final judge ("correct", not just "passes")

A testbench pass is necessary but not sufficient. A repair is counted as **correct** only if it meets all three conditions:
1. it passes the feedback testbench;
2. it passes fresh random stimulus with three unseen seeds (7001–7003);
3. Yosys 0.66 formal equivalence does *not* find a difference (verdict not DIFFERENT).

The formal check is a bounded `sat -tempinduct` with up to 24 steps. It can return EQUIVALENT, DIFFERENT, or UNKNOWN.

**Sanity check (F2).**
- Reference against itself: 142 equivalent, 14 unknown, 0 different.
- Buggy code against reference: 704 different, 28 unknown, 5 equivalent.
- The 5 "equivalent" cases are known blind spots: incomplete sensitivity lists and explicit `x`.

**The judge never feeds back into the loop.**

## 4. Benchmark

| Tier | What it is | Module length (raw lines, F6 pairs) |
|---|---|---|
| **S** | VerilogEval v2 problem with one injected bug (12 mutation operators, 737 pairs over 156 problems) | median 38 (17–78) |
| **X150 / X400** | The same bug *stitched* into a larger flat module (Section 4.1) | 171 (152–187) / 443 (418–462) |
| **O** | 6 new mutation operators never used to build or tune Agent A (950 pairs) | S-size and 400-line versions |
| **R** | 16 human-planted defects from the CirFix benchmark (MIT licence), the single-module scenarios that pass our checks | 16–102 lines |

Source: `tables/t1_module_lengths.md`.

### 4.1 Stitching

A target bug is combined with reference modules from other problems:
- all identifiers are renamed to neutral names, so problem names cannot leak;
- fragment order is shuffled with a fixed seed;
- a differential testbench is generated against the stitched reference.

A pair enters the dataset only if it passes four checks:
1. reference vs. itself shows 0 mismatches;
2. buggy vs. reference fails;
3. replacing only the target fragment with its correct version gives 0 mismatches;
4. only the target's outputs mismatch.

### 4.2 Split, freeze and leak control

**Held-out split.** Problems Prob128–Prob156 are held out. The F6 sample was drawn from them and frozen before the run (40 pairs from 22 problems, seed 5150; SHA-256 hashes committed).

**Answer keys never reach the prompt.** This covers the fixed line, the bug line, the operator, the description and the reference. It is enforced by tests, not by convention; the only exception is the bug location in K4.

**Excluded problems.** Four VerilogEval "debug" problems put the code in their specification. They are excluded from every F6 tier, and a test enforces this.

## 5. Experimental design (registered before the run)

### 5.1 Conditions

All conditions use the same model, prompt content, edit format, budget and judge. **Only location information differs.**

| Code | Condition | Editable region |
|---|---|---|
| K0 | Regenerate | Model rewrites the module from the spec only (Tier S only) |
| K1 | No location | Whole module |
| K3 | Agent A + ladder | Agent A's region, widened by the ladder |
| K4 | Oracle location | The fragment that contains the bug |

A static-regex condition (K2) was dropped before the run, because it was not part of the frozen loop.

### 5.2 Model and settings

| Setting | Value |
|---|---|
| Model | `qwen3.8:latest` (digest `aaee06c39dcf`, 27.3B, Q4_K_M) via Ollama on the department DGX Spark |
| Decoding | Thinking off, seed 42, temperature 0 |
| Budget | 5 replies per run |
| Logging | Every prompt and reply is cached |
| Replay | Offline replay reproduces every run exactly. Across 719 runs it was identical on both the laptop and the DGX |

### 5.3 Questions and predictions (from the plan, written before data)

| RQ | Question | Prediction |
|---|---|---|
| RQ1 | How does repair rate change with module length, with and without location? | With location, the drop is much flatter; the gap is ≥ 15 points at 400 lines |
| RQ2 | Is evidence-based localization better than regex, especially on unseen bug types? | Regex may win on old operators but collapses on new ones; evidence-based does not |
| RQ3 | How many testbench passes are not correct repairs? | More than 0, and higher without location |
| RQ4 | What does a correct repair cost? | Location cuts input tokens by ≥ 50% in long tiers |

### 5.4 Statistics

| Item | Method |
|---|---|
| Primary metric | % correct per condition × tier |
| Planned comparisons | Only two: **K3 vs K1** and **K4 vs K1**, per tier, exact McNemar test on discordant pairs |
| Proportions | Wilson 95% intervals |
| Differences | Cluster bootstrap by problem (10,000 resamples, seed 6000), because 18 problems contribute two pairs each |
| Multiple comparisons | No correction (stated in the plan); there are 6 primary tests, reported as such |
| Other comparisons | Exploratory |

## 6. Results

### 6.1 Execution

| Package | Runs | `LIMIT` |
|---|---|---|
| Core | 400 | 0 |
| Tier O | 120 | 0 |
| Tier R | 32 | 0 |

- The SSH tunnel to the DGX dropped several times. Affected runs were resumed without consuming budget, as the rules allow.
- Frozen files were unchanged throughout (`git diff 2034914` on the frozen list is empty).

### 6.2 RQ1: the dilution curve

![Dilution curve](figures/f7_dilution_curve.png)

| % correct (N = 40 per cell) | S | X150 | X400 |
|---|---|---|---|
| K0 regenerate | 62.5 | — | — |
| K1 no location | 90.0 | 70.0 | 67.5 |
| K3 Agent A + ladder | 90.0 | 75.0 | 70.0 |
| K4 oracle location | 97.5 | 90.0 | 80.0 |

Full cells with Wilson intervals are in `tables/t2_core_cells.md`.

![Planned comparisons](figures/f7_primary_comparisons.png)

| Planned test | S | X150 | X400 |
|---|---|---|---|
| K3 − K1 (points) | +0.0 (2:2, p = 1.0) | +5.0 (3:1, p = 0.625) | +2.5 (3:2, p = 1.0) |
| K4 − K1 (points) | +7.5 (3:0, p = 0.25) | **+20.0 (9:1, p = 0.0215)** | +12.5 (7:2, p = 0.18) |

Intervals are in `tables/t3_core_primary.md`.

**Findings for RQ1:**
- **Longer modules are harder in every condition.** K1 drops 22.5 points from S to X400.
- **K3 vs K1: no detectable gain.** The prediction (≥ 15 points at 400 lines) is **not met** for our localizer (+2.5). With N = 40 this means *not detected*, not *proven zero*.
- **K4 vs K1: same direction in all three tiers.**
  - Significant under the planned test only at X150.
  - The cluster-bootstrap intervals exclude 0 at X150 and X400.
  - With 6 primary tests, one p ≈ 0.02 does not survive a Bonferroni correction (0.05/6 ≈ 0.008).
  - Read this as an *indication* that a correct location helps, larger at X150/X400 than at S, not as a confirmed effect.
  - At 400 lines K4 is +12.5, close to but below the predicted 15.
- **The K3–K4 gap is the unused value of location** (exploratory): −7.5, −15.0 and −10.0 points.
- **Regeneration (K0) is far worse than editing** (exploratory): 25 vs 36 correct on Tier S, p = 0.019. The model is repairing, not reproducing a memorised solution.

### 6.3 RQ2: localization

![Localization](figures/f7_localization.png)

Fragment-level, held-out (`tables/t7_localization_f3.md`):

| Method | X400 Top-1 | X400 Top-3 | S Top-1 |
|---|---|---|---|
| Agent A v3 | 58.8% | 81.0% | 59.3% |
| Direct driver of failing output | 44.4% | 54.9% | 55.9% |
| Agent A v1 (regex) | 29.0% | 48.7% | 71.7% |
| Random fragment | 1.2% | 3.6% | 29.3% |

**Off-line comparison (F3):**
- On long modules, v3 beats a simple but strong heuristic (the direct driver of the failing output) by 14.4 points Top-1.
- It beats the v1 regex by 29.8 points.
- On short modules the regex localizer still wins (71.7% vs 59.3%). This was expected: the regex rules were written against these operators, and short modules have few fragments.

**Inside the repair loop (F6, K3; `tables/t8_localization_in_loop.md`).** Agent A's first region contained the bug in:

| Package | Runs containing the bug |
|---|---|
| Core | 72/120 (60.0%) |
| Tier O, new operators | 24/60 (40.0%) |
| Tier R, human-planted | 14/16 (87.5%) |

**Findings for RQ2:**
- The **regex half of the prediction is untested.** The regex condition was dropped, so we have no regex numbers on the new operators.
- What we *can* say is that evidence-based localization **also drops on unseen operators** (60% → 40%). The prediction that it "does not collapse" holds only partly.

### 6.4 RQ3: false passes

Testbench passes that the final judge rejected: **5 of 402 passing runs** across all packages.

| Condition | False passes |
|---|---|
| K1 | 1 |
| K3 | 2 |
| K4 | 2 |

Examples (re-judged): `Prob153_gshare` (S, K1) and `Prob070` (OX400, K3) passed fresh stimulus but were found DIFFERENT by Yosys. `Prob150` (X400, K4) failed fresh stimulus.

**Finding for RQ3:** the prediction that false passes are more common without location is **not supported**. False passes are rare, and no condition stands out.

**Important caveat:** at X150/X400 most passing repairs end in a formal UNKNOWN (Section 7). There, "correct" rests mainly on fresh stimulus from the same generator as the feedback testbench.

### 6.5 RQ4: cost

| Median input tokens per run | S | X150 | X400 |
|---|---|---|---|
| K1 | 1,354 | 7,376 | 18,574 |
| K3 | 1,839 | 10,548 | 18,844 |
| K4 | 1,360 | 6,735 | 17,714 |

K3 also took 1.3–2× the wall-clock time of K1 (`tables/t2_core_cells.md`).

**Finding for RQ4:** the prediction (≥ 50% fewer input tokens with location) is **falsified for our design.**
- Our prompt always contains the full module. Location only restricts the edit, so it cannot reduce input tokens.
- K3 uses *more*, because a wrong first region costs extra replies.
- Context reduction (as in ChipV-RTL) is a different design that we did not test.

### 6.6 Exploratory: new operators and human-planted bugs

| Tier | K1 correct | K3 correct |
|---|---|---|
| OS | 20/30 | 19/30 |
| OX400 | 12/30 | 13/30 |
| R | 8/16 | 8/16, the same pairs |

Source: `tables/t5_tier_o_r_cells.md`, `tables/t6_tier_o_r_comparisons.md`.

- **Tier O** is harder than the core and shows the same length effect.
- **Tier R** modules are short, so location adds nothing even though Agent A was right in 14/16.
- Tier R tests bug *type* (human-planted), not length.
- These numbers are **not comparable** to CirFix's 16/32. The subset (16 of 21 single-module scenarios), the oracle (our differential testbench + fresh stimulus + formal vs. their VCS testbenches) and the method all differ.

### 6.7 Judge robustness check (partially complete)

After F6 we found that the final judge is not fully deterministic. When Yosys exceeds its 300-second wall-clock limit, the verdict becomes UNKNOWN, which counts as "not different". A candidate near that limit can therefore flip between DIFFERENT and UNKNOWN depending on machine load. Re-judging moved two cells by +1 (S K3 and X150 K4: 36 → 37).

The official F6 numbers above are unchanged (decision of 27 Nov). A re-judge of every passing repair is running on the DGX:
- no wall-clock limit;
- same 24-step bound;
- a fixed per-process memory cap.

Tier O was re-judged on 1 Dec: the cells match the official numbers (OS K1 20 / K3 19; OX400 K1 12 / K3 13), with 34 EQUIVALENT, 30 UNKNOWN, and 1 DIFFERENT. Core and Tier R are still pending. Results are reported separately in `results/v3/f6_o/f6_robust.md`.

## 7. Threats to validity

- **Synthetic bugs and synthetic long modules.**
  - Core bugs are single-token mutations.
  - X150/X400 are stitched from independent problems, so their parts do not interact like real IP.
  - In F1 the bug line directly wrote the failing output in 18 of 20 X400 pairs, so the simulator log already points close to the bug.
- **Weak formal verdicts on long modules.**
  - At X150, 34 of 37 passing K4 repairs ended in formal UNKNOWN (21 by the time limit).
  - "Correct" there relies mostly on fresh random stimulus from the same generator as the feedback testbench.
- **Judge timing** can shift a cell by ±1 (Section 6.7).
- **Sample size.** N = 40 pairs from 22 problems detects effects of about ±20 points, not ±5.
- **The tiers share the same 40 bugs,** so they are not independent samples.
- **One model and one seed.** Temperature 0 makes runs deterministic, so model variance is not measured.
- **Agent A tuning.** Agent A was tuned on stitched 400-line development pairs and generalises less well to new operators (40% top-1 in loop).
- **Development and pilot numbers are not results.** F1, F3-K3 and F4 numbers (for example K4 20/20 vs K1 17/20 at X400 in F1) were used only for go/no-go and design decisions.

## 8. Plan for semester 2

- **Demo (final term, about June 2027).**
  - A small emergency-brake controller on an FPGA, with a planted bug.
  - Shown before and after VeriFix, as simulation and then on the board.
  - It lives in a separate `demo/` folder and is not counted as evidence.
- **Research direction (to be decided after this report).** Candidates:
  - improve localization quality, since the K3–K4 gap is where the value is;
  - test context reduction, which is the design RQ4 actually needs;
  - real-bug benchmarks.

## Appendix A: Reproducing every number

Exact replay needs **Icarus Verilog 13.0** and **Yosys 0.66**. Icarus 12.0 produces
different log text (for example a different mismatch count), which can make a cached
reply miss its cache key.

The F6 judge needs the best candidates, and `work/*_best.sv` is not committed.
Recreate it with an offline replay before re-judging:

```bash
cp -r results/v3/f6_inti /tmp/replay_f6_inti
FIXER_BACKEND=http python scripts/run_f1.py --pairs-file eval/f6_inti_pairs.txt \
  --out /tmp/replay_f6_inti --tiers S,X150_heldout,X400_heldout \
  --conditions K0,K1,K3,K4 --offline
python scripts/f6_report.py --out /tmp/replay_f6_inti   # core cells, tests, curve

# Tier O: same replay with eval/f6_o_pairs.txt, tiers OS,OX400, conditions K1,K3.
# Tier R: same replay with eval/f6_r_pairs.txt, tier R, conditions K1,K3.
# Then run f6_report.py on the replay folder.

python scripts/f7_tables.py                            # tables in Documentation/F7/tables/
python scripts/f7_figures.py                           # figures in Documentation/F7/figures/
python eval/agent_a_v3_eval.py eval --tier X400_heldout --split heldout   # F3 localization
python -m pytest tests -q                              # full test suite
```

**Artefacts recorded at the time (the freeze was lifted on 2026-12-07):**
- Agent A: `50072b9`.
- Agent B + loop: `2034914`.
- F6 plan: `fae2cf2`.
- F6 sample and hashes: `cea96fc` (Tier R updated in `10ab8c0`, before the run).
- Model digest: `aaee06c39dcf`.

Plans written before each run are consolidated in `Documentation/F1`–`F6`/`Plan.md`. F2 and F3 did not have a full pre-registration; their `Plan.md` reconstructs it from Blueprint v3 and FACTS. Results are in `Done.md`.

## Appendix B: References (checked against PDFs)

- H. Ahmad, Y. Huang, W. Weimer. *CirFix: Automatically Repairing Defects in Hardware Design Code.* ASPLOS 2022. doi:10.1145/3503222.3507763.
- B. Yao, N. Wang, X. Liu, et al. *ARSP: Automated Repair of Verilog Designs via Semantic Partitioning.* arXiv:2508.16517.
- H. Lyu, D. Huang, Y. Zhu, et al. *QiMeng-ChipV-RTL: Exploiting Information Locality for IP-level Verilog Generation.* arXiv:2602.00704.
- VerilogEval v2: benchmark source of the 156 problems. *(Reference to be checked against its PDF before submission.)*

## F7: Paper Citation Verification (Blueprint §8 rule 7)

- Checked 27 November 2026 against the original PDFs. PDFs are stored in
  `../papers/` (outside the repo), with a source index in `../papers/SOURCES.md`.
- **Only numbers in the “Verified” table may be quoted in the report and slides.**
- The link list came from the user (made with NotebookLM). The title of each PDF was
  checked after download.

## Verified

| Paper | Claim that may be quoted | Location in the PDF |
|---|---|---|
| **ARSP** (arXiv 2508.16517) | 142 of 145 bugs (97.93%) lie entirely inside one semantic fragment. Bugs come from 42 modules: the MEIC benchmark + a private industrial dataset (not all are real bugs). Fragments: median 34 lines, mean 28.3, 90th percentile 51 lines. One fragment is 14.6% of a module on average | bug-study section (near Figure 3) |
| **ChipV-RTL** (arXiv 2602.00704; called “LocalV” in the summary) | Information locality cuts the context needed by **70.8% (RTL Agent), 54.8% (Merger Agent), 61.6% (Debugger Agent)** on REALBENCH | Figure 8 + text, p. 9 |
| **CirFix** (ASPLOS 2022, DOI **10.1145/3503222.3507763**) | 32 defect scenarios. *Plausible* repairs 21/32, *correct* 16/32. Defects planted by three hardware experts. Projects: 6 from a VLSI course + 5 from OpenCores (11). Simulator: Synopsys VCS | abstract; Table 2 (projects), Table 3 (defects), evaluation section |

## Corrections to old documents

| Old claim | Fact | Where |
|---|---|---|
| “LocalV reports 60–70%” (token reduction) | 54.8–70.8% of context, depending on the agent (Figure 8). The arXiv title is ChipV-RTL | blueprint §3 RQ4. Not changed in the blueprint; the report uses this number |
| CirFix DOI `10.1145/3503222.3507727` (NotebookLM list) | `10.1145/3503222.3507763` (printed in the PDF, matches DBLP) | user link list |
| “HDL-FixBench: best 40.3%, 57 bugs” | **Paper not found** (blueprint D7, 24 Nov). Removed from slides, Q&A, FACTS (27 Nov) and replaced with verified CirFix/ARSP | FACTS §2/§3/§8 |

## Not verified (do not quote numbers until a PDF is available)

- HWE-Bench (arXiv 2604.14709), RTL-Repair (ASPLOS 2024), “What Do RTL Repair
  Benchmarks Actually Measure?” (arXiv 2610.28595). All three are mentioned in the
  blueprint but are not in the user’s PDF list.
- The qualitative claim “cheap → strong model ladder (AutoChip, C2HLSC)” (blueprint
  §4.4). Check before use.
- Other papers in the list (AutoVeriFix, AutoChip, ChipSeek, DeepRTL, EARL, HiVeGen,
  VeriPrefer, LLM4SecHW, QiMeng, REvolution, RTLRepoCoder, VFlow, VeriOpt, VeriRAG,
  VeriReason, C2HLSC, HLS-Eval, SAGE-HLS): PDFs exist and titles match. Numbers from
  each paper are checked when they are about to be quoted.

## How to check

- Text is extracted with `pdftotext -layout`. In two-column PDFs, sentences can be
  cut. For example, the ChipV-RTL number was not found by `grep` and only appeared
  after the page was rendered.
- **Numbers not found by text search must be checked visually before being declared
  absent.**
