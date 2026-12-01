# F1 Extension: Results (25 November 2026)

Rules: `Documentation/F1/Perluasan-Rencana.md` (commit `41f86d0`, before the run).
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
