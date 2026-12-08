# F4 — Agent B v3 and the Escalation Ladder: Plan

> Edit format, guard v2, and the K3 ladder test (v1 vs v2 vs K1). Status: completed 26 November 2026. The v2 ladder is a negative result; v1 is kept.

> This file preserves the pre-registered plan and records the remaining work. The rules were committed before the run; do not rewrite them after the fact.

> "Frozen" in this plan means the experimental freeze at run time; the file freeze was lifted on 2026-12-07.

## F4: Agent B v3 + Escalation Ladder

Written 26 November 2026, **before** the run. The main choices (prompt, v2 rules,
conditions) were approved by the user in this session.

## Status of F4 items (blueprint §4.3, §4.4, §7)

| Item | Status |
|---|---|
| Edit format + guard v2 | Done (25 Nov): 737/737 S and 47/47 X400 answer keys pass as edits |
| Unparseable / out-of-region replies rejected with a recorded reason | Done: `edit_error` per step in the `steps` record |
| Replay from cache gives identical results | Built now: `--offline` mode in `run_f1.py` (no model call; a reply not in cache → `LIMIT`), test `test_replay_from_cache_gives_identical_record`, and real replay `results/v3/k3_dev` → `results/v3/f4_replay_k3dev` |
| Local context + evidence package in the prompt | **Not used (user decision 26 Nov).** Prompt stays full numbered module + simulator log, same as F1 and K3. Reason: all F1/K3 numbers use this prompt, it fits (±17,800 tokens), and K1/K3/K4 differ only in location information. Recorded as a deviation from blueprint §4.3 item 2 |
| Escalation ladder | v1 exists (K3). v2 is tested below |

## Ladder v2 (`K3v2` in `src/repair_v3.py`)

Ladder v1 (`K3_STAGE_BY_CALLS = (1, 1, 2, 3, 4)`) stays as the base, plus two rules.

**(a) An edit outside the region but still inside the cone opens the region.**
- If a reply is rejected and its hunk touches lines outside the region, count those
  lines.
- If **all** those lines are inside candidate fragments (intersection of
  failing-output cones according to Agent A), those fragments are added to the
  region.
- The **same** reply is applied again with the new region, without a new call.
- The extra region stays for the following replies until an edit is accepted. After
  that, Agent A recomputes, and the extra region is dropped.
- If even one line is outside the cone, the reply is rejected as in v1.
- The bug fragment is always in the cone (737/737, 386/386, 238/238 in F3), so this
  rule cannot open the whole module.

**(b) A repeated answer shifts the remaining schedule up.**
- “Repeated” means the normalized hunk (line numbers + OLD + NEW, spaces ignored)
  is exactly the same as an already rejected attempt on the same best code.
- Every repeated answer adds `offset += 1`, and the step is
  `min(4, v1_schedule + offset)`.
- Example: if reply 2 repeats reply 1, the steps become 1, 1, **3, 4, 4**, not
  1, 1, 2, 3, 4.
- Why an offset: an increase that applies only to the next reply has no effect,
  because reply 3 is already higher in v1.
- The rejected-attempt list is cleared whenever an edit is accepted.

**Same as v1:**
- 5-reply budget and counting.
- Prompt built exactly like K3. The first reply of v1 and v2 is identical, so K3v2
  uses the K3 cache and the same prompt does not call DGX twice.
- Frozen Agent A `50072b9` and its weights are untouched.
- K1 and K4 are unchanged.

**Origin of the rules:** both were proposed from the 47 K3 dev pairs.
- (a) from Prob034 and Prob074: the first reply edited the actual bug line but was
  rejected.
- (b) from Prob080, Prob119, and Prob121: reply 2 is identical to reply 1.

Therefore both **must be tested on new pairs**.

## Sample

- `eval/f4_pairs.txt`, created by `python scripts/select_f4_pairs.py`,
  deterministic with seed 20261126.
- 40 X400 pairs from `data/stitched/X400_tune` (dev, Prob001–127). All pass the 4
  checks and have never been used for repair.
- Two strata by frozen Agent A v3 Top-1 in `eval/agent_a_v3_tune_eval.json`:
  - **miss** (20 of 56 candidates): if_negate 8, op_swap 4, posedge_to_negedge 4,
    logic_invert 3, cmp_flip 1.
  - **hit** (20 of 330).
- Max 2 pairs per problem.
- The stratum is determined with `bug_line`, only for **selection**. `bug_line`
  never enters the prompt.
- The miss stratum is deliberately over-represented. On the 386 pairs, Agent A Top-1
  is 87% (tuning data), so a random sample would give only ±5 wrong-localization
  cases.

## Conditions and order

- Per pair, conditions run in order **K3 → K3v2 → K1**. Model, digest, seed 42,
  temperature 0, thinking off, and guard are the same as F1/K3.
- Results in `results/v3/f4_ladder/`, log in `results/v3_f4_ladder_run.log`.

```
python scripts/run_f1.py --pairs-file eval/f4_pairs.txt --out results/v3/f4_ladder --tiers X400_tune --conditions K3,K3v2,K1
python scripts/f1_report.py --out results/v3/f4_ladder
```

## What is reported

All numbers are reported per stratum and total. Rates are not merged without the
stratum label.

- Pass and correct (F2 final judge).
- PASS on the first reply.
- Ladder step where PASS was reached.
- Number of replies until PASS.
- How often rules (a) and (b) trigger.
- Exact McNemar K3v2 vs K3 and K3v2 vs K1. All exploratory (dev, N = 40).

## Decision rules (fixed now)

1. **v2 is used in F6** if pairs **correct** only in v2 ≥ 1 and more than correct
   only in v1.
2. **If tied** (same number of discordant pairs), v2 is used only if total replies in
   the miss stratum are fewer than v1. Otherwise v1 is kept.
3. **If v1 has more correct-only pairs**, v1 is kept and v2 is reported as a negative
   result.

This result only shows a direction, not proof (small N, dev). After the decision,
**Agent B + orchestrator are frozen**, and the commit hash is recorded in FACTS
before F5/F6.

## What is next

- F4 is closed. The v2 ladder did not beat v1 (K3v2 vs K3 0:2, p = 0.5), so v1 is the final ladder.
- The local-context/evidence-package prompt was deliberately not used; the full numbered module + simulator log stays. This is recorded as a deviation from Blueprint v3 §4.3 item 2.
- No further ladder change is planned. Re-open only as a new experiment with a new pre-registration.
