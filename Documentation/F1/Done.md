# F1 — Zero Experiment: Done

> Question: does giving the fixer a location help at 400 lines, and can short problems be solved from the specification alone? Status: completed 25 November 2026. Gate H decided to continue to F3.

> `VERIFIX-FACTS.md` is the only number source. This file records the phase; it does not replace FACTS.

## F1: Zero experiment, results (25 November 2026)

Rules: `Documentation/F1/Plan.md` (committed before the first model call,
including the guard corrections from the smoke test). All numbers here are from the
**dev** split and are used for **Gate H**, not as VeriFix accuracy.

## Machine and run

- `qwen3.8:latest`, digest `aaee06c39dcf`, on shared Ollama DGX through tunnel 11435.
- Thinking off, seed 42, temperature 0, `http` backend.
- 20 dev pairs (`eval/f1_pairs.txt`). 100 runs, **0 service errors, 0 timeouts,
  0 `LIMIT`**.
- Calls were much faster than expected: median 2.5 s per pair at S, 23 s at X400
  (prompt ±17,400 tokens).
- Results: `results/v3/f1/` (`summary.csv`, `report.md`, `report.json`). Log:
  `results/v3_f1_run.log`.

## Main results

| Tier | Condition | Pass | 95% CI | Correct | PASS on reply 1 | PASS touches bug line | Rejected replies / total |
|---|---|---|---|---|---|---|---|
| S | K0 `regen` (first run, wrong loop, see below) | 12/20 | 0.39–0.78 | 12 | 11 | – | 0/53 |
| S | **K0 `regen` (fixed loop)** | **16/20** | 0.58–0.92 | 16 | 11 | – | 0/41 |
| S | K1 `no-location` | 20/20 | 0.84–1.00 | 20 | 20 | 20 | 0/20 |
| S | K4 `oracle` | 20/20 | 0.84–1.00 | 20 | 20 | 20 | 0/20 |
| X400 | K1 `no-location` | **17/20** | 0.64–0.95 | 17 | 16 | 17 | 6/34 |
| X400 | K4 `oracle` | **20/20** | 0.84–1.00 | 20 | 19 | 20 | 0/21 |

- **No false pass was detected.** Every passing candidate also passed fresh
  stimulus (seeds 7001–7003), and none was DIFFERENT. The strength of evidence
  differs by tier:
  - **S:** formally proven EQUIVALENT for K0 15/16, K1 19/20, K4 19/20; the rest
    UNKNOWN (K0 numbers from `results/v3/f1_k0fix/report.json`).
  - **X400:** formal always UNKNOWN (EQUIVALENT is not reached at 400 lines, F2),
    and fresh stimulus uses the same generator as the feedback testbench, only a
    different seed.
    - Candidate text exactly equal to the reference (spaces ignored): K1 15/17,
      K4 18/20.
    - The other two (Prob070, Prob118, in K1 and K4) are **not refuted**, not proven
      correct.
    - Prob118: `= 0` became `<= 0` in the reset branch.
    - Prob070: `assign n710 = (n940 == n512) ? n940 : 1'bx;` simplified to
      `assign n710 = n940;` (the `1'bx` arm is *don't care* in the reference). In
      K1 the candidate also differs from the reference on line `n512`.
- **K4 vs K1:** at S 20 vs 20. At X400 **20 vs 17, 15 points**: 3 pairs pass only
  in K4, 0 only in K1, exact McNemar p = 0.25.
  - PASS on the first reply: K4 19 vs K1 16.
  - With seed 42 and temperature 0, repeated answers are often identical even with
    rejected-attempt history (the 3 K1 failures below). So 5 answers are roughly a
    few distinct attempts, and first-reply PASS is the more honest comparison.
- K1 and K4 prompt lengths are practically equal (median 17,403 vs 17,401 tokens
  per answer), as designed.

## The three K1 failures at X400

| Pair | What the model did | Cone from the failing output (`x_tier_cone_stats.py`) |
|---|---|---|
| `Prob080_timer__if_negate__L12` | 5× added 6 new `assign` statements for the wrong output (although that output already had a driver); rejected by the guard for >5 lines. The real bug: `if` condition on line 149 | The bug does **not** directly write the failing output; cone 18 fragments (F1 median: 3) |
| `Prob099_m2014_q6c__op_swap__L10` | 5× edited line 290, bug on line 308 | Direct; cone 7 |
| `Prob109_fsm1__logic_invert__L25` | 5× edited line 321, bug on line 323 | Direct; cone 7 |

Cone sizes for the 20 pairs, sorted (`x_tier_cone_stats.py`): 45, 35, **18**, 15,
**7**, 7, **7**, 5, 4, 4, 2, 2, then 1 × 8. Bold = failed at K1.
- All three failures are among the 7 pairs with cone ≥ 7; no failure in the 13
  pairs with cone ≤ 5.
- But the two largest cones (Prob081: 45, Prob091: 35) passed at K1. So it is not
  “the largest cone fails”.

The model chose the wrong location and repeated the same answer despite the
rejected-attempt history (same pattern as Prob113 on 25 Nov midday). This is an
observation from 3 cases, not proven causation.

## K0: a bug in the loop, found after the run

In the first run, all eight K0 failures were modules that failed to compile (empty
mismatch). The cause in `src/repair_v3.py`:
- The initial K0 score was the score of the **buggy code**.
- A module that fails to compile scores worse, so it was never accepted as “its own
  best module”.
- As a result, the model retried without ever seeing the error message.

This **violated the written rule** (“after the first reply: its own best module +
simulator feedback”).

Fix: the initial K0 score is the worst possible, so the first candidate is always
accepted and its error is sent back
(`tests/test_repair_v3.py::test_k0_sees_its_own_compile_error`). K0 was rerun on
all 20 pairs (`results/v3/f1_k0fix/`). Both numbers are reported; the one used is
16/20, because that follows the rule. K1 and K4 are not affected: the initial buggy
score is correct for them.

The four remaining K0 failures (`Prob058`, `Prob068`, `Prob115`, `Prob126`) are
model failures.

## Gate H (rules from the plan, read literally)

| Rule | Result | Decision by rule |
|---|---|---|
| X400: K4 − K1 ≥ 15 points → continue full plan | **15.0 points** (20 vs 17) | **Continue** |
| S: K0 ≥ K1 → Tier S becomes a sanity check | K0 16 < K1 20 | Not triggered |

What must be written with this decision:

1. **The difference is exactly at the threshold**, comes from 3 pairs, and is not
   significant (p = 0.25, N = 20). K4 is at the ceiling (20/20), so the true
   difference could be larger or smaller. This is a direction signal, not proof.
2. **Tier S is at the ceiling** for K1 and K4 (20/20). This confirms blueprint D1:
   in short modules, localization cannot show a benefit.
3. **K0 passes 16/20 at Tier S without seeing the buggy code.** Most S problems can
   be solved from the specification alone. This supports D4 (HDLBits memorization
   risk), although K1 is still higher.
4. This Tier X is shallow: the bug directly writes the failing output in 18/20
   pairs (plan, “Known context”). The only non-shallow pair (Prob080) is one of the
   K1 failures.

## Reproduction

**Do not rerun the commands in `results/v3/f1/` with K0.** The K0 row there was
produced by the old loop (commit `0219f74`). The loop is now fixed, so K0 would
call the model again and overwrite `summary.csv`.

Replay K1/K4 was tested (25 Nov) on a copy: 80/80 rows identical, 0 new model calls.
`run_f1.py` still checks the model digest through the tunnel, so replay also needs
the tunnel.

```
# copy first if you only want to inspect (the run overwrites summary.csv)
python scripts/run_f1.py --pairs-file eval/f1_pairs.txt --out <copy of results/v3/f1> --conditions K1,K4
python scripts/run_f1.py --pairs-file eval/f1_pairs.txt --out <copy of results/v3/f1_k0fix> --tiers S --conditions K0
python scripts/f1_report.py --out results/v3/f1
python scripts/f1_report.py --out results/v3/f1_k0fix
python scripts/x_tier_cone_stats.py
```

## F1 Extension: Results (25 November 2026)

Rules: `Documentation/F1/Plan.md` (commit `41f86d0`, before the run).
Dev split, **not accuracy**.

## Run

- 27 reserve pairs × K1/K4 at X400, 54 runs. 0 service errors, 0 `LIMIT`.
- Same model and settings as F1.
- Results: `results/v3/f1_ext/` (`summary.csv`, `report.md`). Log:
  `results/v3_f1_ext_run.log`.

## Results

| | K1 | K4 | Difference | K4 only / K1 only | McNemar p |
|---|---|---|---|---|---|
| F1 (20 pairs) | 17 | 20 | 15.0 points | 3 / 0 | 0.25 |
| Extension (27 pairs) | 24 | 26 | 7.4 points | 3 / 1 | 0.625 |
| **Combined (47 pairs)** | **41** | **46** | **10.6 points** | **6 / 1** | **0.125** |
| PASS on first reply, combined | 38 | 45 | 14.9 points | | |

Final judge (extension):
- Every pass also passed fresh stimulus.
- Formal always UNKNOWN (X400).
- Text exactly equal to the reference: K1 20/24, K4 23/26. The rest are not refuted.

## Failures

| Pair | Condition | What happened |
|---|---|---|
| `Prob121_2014_q3bfsm__if_negate__L13` | K1 | Wrong location in every answer (282, 426, 374/376). The bug does not directly write the failing output |
| `Prob111_fsm2s__cmp_flip__L26` | K1 | First edit on line 169 (wrong) reduced mismatches 802 → 780, so it was accepted, and later attempts worked on contaminated code. It eventually touched the bug line, still 22 mismatches |
| `Prob079_fsm3onehot__logic_invert__L11` | K1 | Found the bug line (175), the fix was wrong |
| `Prob028_m2014_q4a__if_negate__L9` | **K4** | Edited the correct lines (398–399), the fix was wrong, then failed to compile. Not a location problem |

## Ordering decision (rule from the extension plan)

Combined 47 pairs: **K4 − K1 = 10.6 points ≥ 10** → **F3 (Agent A v3) directly.**

What must be written with this decision:
- The difference in the 27 new pairs (7.4 points) is smaller than in F1 (15 points).
  The combined estimate ±10 points is more trustworthy than F1 alone.
- The direction is consistent (6 pairs pass only in K4, 1 only in K1), but **not
  significant** (p = 0.125).
- The decision is again just above the threshold.
- The first-reply difference is larger (14.9 points). This matches the observation
  that repeated answers are often identical (FACTS §9 no. 13).
