# F3 — Agent A v3: Plan

> Evidence-based localization: fragments, cones, Ochiai + distance, frozen before heldout. Status: completed 25 November 2026. The K3 quick test was added on 26 November to feed F4.

> This file preserves the pre-registered plan and records the remaining work. The rules were committed before the run; do not rewrite them after the fact.

> "Frozen" in this plan means the experimental freeze at run time; the file freeze was lifted on 2026-12-07.

## F3 plan (from Blueprint v3 §4.2 and §7 F3)

The full F3 pre-registration was never written as a separate file; the design and the
tuning record are in `Done.md`. The plan that was executed was:

1. Build the fragment parser and the read/write dependency graph on `tools/stitch.py`.
2. Rank fragments with the failing-output cone, Ochiai, distance to the failing output, and A4 lint.
3. Tune the weights only on the 386 X400 dev pairs.
4. Freeze Agent A v3, then run heldout X400 once (238 pairs).
5. Report Top-1/Top-3/MRR and a "without layer X" table; no rule change after seeing heldout.

The K3 quick-test plan is preserved below.

## K3 Quick Test (dev): Does Agent A v3 Close the K1 → K4 Gap?

Written 25 November 2026, **before** the run. Approved by the user. Not in the
blueprint; its purpose is to guide F4, not to make a research claim.

## Question

On the 47 X400 dev pairs, K1 (no location) passed 41 and K4 (perfect location)
passed 46. How many pass when the location comes from Agent A v3 (K3)?

## Rules

- **Sample:** 47 X400 pairs = `eval/f1_pairs.txt` (20) +
  `eval/f1_ext_pairs.txt` (27). All dev.
- **Same as F1:** model (`qwen3.8:latest`, digest `aaee06c39dcf`), thinking off,
  seed 42, temperature 0, edit format, guard v2, 5-reply budget, counting rules.
- **Frozen Agent A v3** (commit `50072b9`, weights from
  `eval/agent_a_v3_freeze.json`).
  - Input: the current best code + its full simulation log.
  - Recomputed whenever an edit is accepted but not yet PASS, because the code and
    log change.
- **Ladder by number of replies already used** (`K3_STAGE_BY_CALLS` in
  `src/repair_v3.py`):

| Reply | Step | What may be edited |
|---|---|---|
| 1–2 | 1 | Top-1 fragment |
| 3 | 2 | Top-3 fragments |
| 4 | 3 | All candidates (intersection of failing-output cones) |
| 5 | 4 | Whole module (same sentence as K1) |

- **Prompt:** same as K4. The only difference is the location sentence: “the bug is
  most likely inside lines a-b” or “…inside one of these line ranges: …”, because
  Agent A’s location is not certain.
- **Ties at rank 1** are broken by line position (order from `localize_v3`). The
  number of tied fragments is recorded per reply (`top1_ties`).
- **Results:** `results/v3/k3_dev/`.

## What is reported

- K3 pass compared with K1 and K4 on the same pairs.
- Exact McNemar K3 vs K1 and K3 vs K4.
- PASS on the first reply.
- Ladder step where PASS was reached.
- F2 final judge.

All comparisons are exploratory (dev, N = 47).

## How the result is used

No gate. The result is used to design the F4 ladder (for example, how many replies
per step) and is recorded as is. If K3 ≈ K1, that is also a finding: the available
automatic localization is not yet enough for this model.

## Commands

```
python scripts/run_f1.py --pairs-file eval/k3_dev_pairs.txt --out results/v3/k3_dev --tiers X400 --conditions K3
python scripts/f1_report.py --out results/v3/k3_dev
```

## What is next

- F3 is closed. The heldout X400 result is Top-1 fragment 58.8% / Top-3 81.0% / MRR 0.721; weak operators are `posedge_to_negedge` (18%) and `if_negate` (37%).
- Do not retune the weights: that would invalidate F6. Generalization is measured by Tier O and Tier R in F6.
- The K3 quick test (45/47 vs K1 41 vs K4 46) guided the F4 ladder; the final ladder is v1.
