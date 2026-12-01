# K3 Quick Test (dev): Results

Run 25–26 November 2026 according to `K3-Rencana.md` (rules committed before the
run, commit `13e00f3`). No rule changed during the run.

## Run

- 47 X400 dev pairs, with the same model, digest, seed, guard, and budget as F1.
- Frozen Agent A v3 (`50072b9`).
- Results in `results/v3/k3_dev/`, log in `results/v3_k3_dev_run.log`.
- DGX was much slower than at F1: median 170 s per pair, versus 23 s at F1. The
  prompt is the same length (±17,800 tokens), so the likely cause is load from other
  DGX users. This does not affect the result, because there is no per-pair time
  limit and no timeout.

## Main results (same pairs, N = 47)

| Condition | Pass | PASS on reply 1 | PASS touches bug line | Correct (final judge) |
|---|---|---|---|---|
| K1 no location (F1) | 41 | 38 | 41 | 41 |
| **K3 Agent A v3 + ladder** | **45** | **39** | 45 | 45 |
| K4 oracle location (F1) | 46 | 45 | 46 | 46 |

- **K3 vs K1:**
  - 5 pairs pass only in K3: Prob079, Prob080, Prob099, Prob109, Prob111.
  - 1 pair passes only in K1: Prob028.
  - Exact McNemar p = 0.22.
- **K3 vs K4:**
  - 0 pairs pass only in K3, 1 only in K4 (Prob121).
  - p = 1.
- **The K1 → K4 gap is 5 pairs; K3 closes 4 of them.** This is dev and N is small,
  so it is a direction, not proof.
- **Ladder step where PASS was reached:**
  - Step 1 (top-1 fragment): 40.
  - Step 2 (top-3): 2.
  - Step 3 (cone): 1.
  - Step 4 (whole module): 2.
- **The rank-1 fragment contains the bug line in 41 of 47 pairs (87%).** This
  matches dev tuning Top-1 (87.2%) and is higher than heldout X400 (58.8%). All 47
  are dev, so the number on new data may be lower.
- **Final judge (`results/v3/k3_dev/report.md`):** 45/45 passing candidates also
  passed fresh stimulus (seeds 7001–7003), and none was DIFFERENT. Formal always
  UNKNOWN at X400.
  - 41/45 are textually identical to the reference (spaces and module names
    ignored).
  - Prob056 and Prob065 differ only in clearly equivalent notation: parentheses on
    `a&~b | ~c&b`, and `~&{a,b,c,d}` = `~(a&b&c&d)`.
  - Prob070 (`1'bx` simplified) and Prob118 (`=` to `<=` in reset) are not refuted,
    not proven correct. Both are the same as F1.
- **Ties at rank 1:** 44 pairs no tie, 2 pairs a 2-fragment tie, 1 pair a 4-fragment
  tie.

## The cost of a wrong location

**On the first reply, K3 is barely better than K1 (39 vs 38).** Two effects cancel
each other:

- **Agent A helps (5 pairs).** K3 passes on the first reply, K1 does not: Prob039,
  Prob079, Prob099, Prob109, Prob111.
- **Agent A hurts (4 pairs).** K1 passes on the first reply, K3 does not: Prob034,
  Prob060, Prob074, Prob119.
  - All four are `posedge_to_negedge`, the weakest operator for Agent A in F3
    (heldout Top-1 18%).
  - The rank-1 fragment is wrong, and the model is confined there.
  - The ladder still saves all four, but it needs 3–5 replies.

**Wasted signal:**

- **In Prob034 and Prob074, the model’s first answer tried to edit the actual bug
  line** (361 and 222). The guard rejected it because it was outside Agent A’s
  fragment.
- **In Prob121, the bug line (302) was already in step-3 region (301–304)**, but the
  model answered with an edit that changed nothing. It still failed.
- **Prob028 fails in K3 and K4 but passes in K1.**
  - In replies 1–2, the restricted fragment contains the bug (397–402), and the edit
    is accepted as “better”.
  - After that, the best code is locked into a half-finished candidate.
  - K1 passes on reply 2 by editing the same lines (398–399, inside the fragment).
  - So the difference is not the region but the model answer changing because of the
    location sentence. This is model variation, not a location effect.

## Consequences for the F4 ladder (proposal, not decided)

1. **An edit outside the region is used as a signal, not just rejected.**
   - If the model tries to edit outside the region, go up one ladder step.
   - Or add the fragment the model wants to edit to the allowed region, if that
     fragment is in the failing-output cone.
2. **Go up faster when the answer repeats.** With temperature 0, the second answer
   at step 1 is often identical to the first (Prob119, Prob121, Prob080).
3. **Be careful with clock-side bugs.**
   - Agent A is weak for `posedge_to_negedge`.
   - Consider including clocked `always` blocks in the cone as step-1 candidates.
   - **But any rule must be written before seeing the data.** These 47 pairs are
     already used, so the F4 ladder must be tested on other pairs.

## Limitations

- Dev data, and the F1 pairs are also the source of this ladder design. This result
  cannot be the final claim.
- K1/K4 ran 25 Nov and K3 25–26 Nov. The model is the same (digest checked at batch
  start). With seed 42 and temperature 0, answers are deterministic for the same
  prompt, but the K3 prompt differs in the location sentence.
- Final judge at X400: formal always UNKNOWN (F2), so “correct” here means pass +
  fresh stimulus + not DIFFERENT.
