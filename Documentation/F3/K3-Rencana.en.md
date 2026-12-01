# K3 Quick Test (dev): Does Agent A v3 Close the K1 → K4 Gap? (English translation)

> English translation for reading. The Indonesian original (`K3-Rencana.md`) is the
> authoritative pre-registration record.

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
