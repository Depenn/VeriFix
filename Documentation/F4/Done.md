# F4 — Agent B v3 and the Escalation Ladder: Done

> Edit format, guard v2, and the K3 ladder test (v1 vs v2 vs K1). Status: completed 26 November 2026. The v2 ladder is a negative result; v1 is kept.

> `VERIFIX-FACTS.md` is the only number source. This file records the phase; it does not replace FACTS.

## F4: Ladder Test Results (K3 v1 vs K3v2 vs K1)

Run 26 November 2026 according to `Plan.md` (rules committed before the run,
commit `f2e438e`). No rule changed during the run.

## Run

- 40 new X400_tune dev pairs (`eval/f4_pairs.txt`): 20 in the **miss** stratum
  (Agent A Top-1 wrong) and 20 in the **hit** stratum.
- Model, digest, seed, guard, budget, and frozen Agent A (`50072b9`) are the same as
  F1/K3.
- Results in `results/v3/f4_ladder/`, log in `results/v3_f4_ladder_run.log`, report
  from `python scripts/f4_report.py --out results/v3/f4_ladder`.
- The tunnel dropped once on the first pair (13:20). That pair was recorded
  `LIMIT api_unavailable`, then resumed with `--resume` without repeating existing
  answers.
- Final result: 120 rows, 0 LIMIT.

## Results (correct = pass + fresh stimulus + not DIFFERENT)

| Stratum | Condition | Correct | PASS reply 1 | Replies used | Ladder step of PASS (1/2/3/4) |
|---|---|---|---|---|---|
| miss (20) | K3 v1 | **15** | 2 | 75 | 2 / 5 / 7 / 1 |
| miss (20) | K3v2 | 13 | 2 | 73 | 3 / 1 / 7 / 2 |
| miss (20) | K1 | 12 | 9 | 57 | — |
| hit (20) | K3 v1 | **17** | 15 | 35 | 16 / 1 / 0 / 0 |
| hit (20) | K3v2 | 17 | 15 | 35 | 16 / 1 / 0 / 0 |
| hit (20) | K1 | 15 | 14 | 41 | — |

- **Final judge:** 89/89 passing candidates also passed fresh stimulus (seeds
  7001–7003). Formal always UNKNOWN (X400). No false pass.
- **Strata must not be merged into one rate.** The miss stratum is deliberately
  over-represented (56/386 in the population).

## Paired comparisons (correct)

- **K3v2 vs K3:**
  - miss 0:2, p = 0.5.
  - hit 0:0.
  - The only correct-only v1 pairs: Prob127_lemmings1 `if_negate` and
    `posedge_to_negedge`.
- **K3 vs K1:**
  - miss 5:2, hit 2:0, total 7:2, p = 0.18.
- **K3v2 vs K1:**
  - total 6:3, p = 0.51.

## Decision (rule from the plan)

**v1 is kept.** On the correct metric, v1 has more correct-only pairs (0 vs 2), so
by rule 3 v2 is reported as a negative result. F6 uses `K3` with
`K3_STAGE_BY_CALLS = (1, 1, 2, 3, 4)`. The `K3v2` code remains, but only for
reproduction.

## Why v2 lost (exploratory, seen after the result)

- **Rule (b) skipped ladder step 2.**
  - Reply 2 almost always repeats reply 1 in the miss stratum. Rule (b) triggered 20
    times there, in every pair that failed at step 1.
  - So v2 jumped directly from fragment #1 to the cone (step 3).
  - As a result, PASS at step 2 fell from 5 to 1.
  - In Prob127 `posedge_to_negedge` and Prob079 `logic_invert` L13, v1 passed exactly
    at step 2 (top three fragments). In v2 the cone was wider and the model missed.
    Prob127 failed completely, while Prob079 only passed at step 4.
  - **v2 saved one reply in 7 pairs but lost 2 pairs.**
- **Rule (a) triggered 4 times.**
  - It helped twice: Prob080 passed on reply 2 (v1 reply 3), Prob095 on reply 3
    (v1 reply 4).
  - Once, in Prob074 `op_swap`, the bug fragment (329–331) was opened, the edit was
    simulated, but the result was still FAIL. This pair failed in all three
    conditions.
  - Once, in Prob127 `if_negate`, the fragment was opened, but the edit changed
    nothing. After that the v2 prompt differed (extra region in the location
    sentence), and the answer path diverged from v1, which passed on reply 3.
  - **In the hit stratum, rule (a) never triggered.** Rule (b) triggered 5 times
    without changing the result.
- **Untested idea:** “rule (a) only, without (b)”.
  - This **may not be used yet**, because the idea came after seeing this data.
  - If tested, it must be on new pairs again with rules written before the run.

## Other findings

- **Localization still helps when Top-1 is wrong.** In the miss stratum, K3 15 vs
  K1 12, because the ladder saves those pairs.
  - But K1 is much more likely to pass on the first reply (9 vs 2).
  - So the cost of a wrong location is extra replies, not failure.
- **K1 on this sample (27/40) is far below K1 on the 47 F1 pairs (41/47).**
  - The miss stratum is filled with `if_negate` and FSMs (Prob110, 111, 119, 120,
    127), which are genuinely harder.
  - The two samples cannot be compared directly.

## F4 done

| F4 requirement (blueprint §7) | Evidence |
|---|---|
| 737/737 answer keys pass as guard-v2 edits | `tests/test_edit_format.py` (since 25 Nov) |
| Unparseable / out-of-fragment replies rejected with a recorded reason | `edit_error` per step in `steps` |
| Replay from cache identical | `results/v3/f4_replay_k3dev/`: 47/47 records identical, no model call; `test_replay_from_cache_gives_identical_record` |
| Escalation ladder | v1 selected through this test |

**Agent B + orchestrator frozen** at the commit containing this document. The hash
is recorded in FACTS §7. From now on, changing `src/agent_b_v3.py`,
`src/repair_v3.py`, `src/edit_format.py`, `src/agent_c_validator.py`, or
`src/orchestrator.py` invalidates the F6 numbers.

## Limitations

- Dev data, N = 40, and all p > 0.05. This is only a direction.
- Agent A was tuned on the same 386 pairs that are the source of this sample. On
  heldout, Top-1 is lower (58.8%), so the miss stratum will be larger.
- The miss/hit choice uses `bug_line`, but only to select pairs. `bug_line` never
  enters the prompt.
