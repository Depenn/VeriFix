# F1 Extension: K1 vs K4 on 27 Reserve X400 Pairs (English translation)

> English translation for reading. The Indonesian original
> (`Perluasan-Rencana.md`) is the authoritative pre-registration record.

Written 25 November 2026, **after** seeing the F1 results and **before** the
extension run. Approved by the user.

## Why

At F1, X400 gave K4 20/20 vs K1 17/20: a 15-point difference, exactly at the Gate H
threshold, coming from 3 pairs (McNemar p = 0.25). Agent A v3 (F3) needs 3–4 work
days and its value depends on this signal. This extension is **post-result**, so it
must not change the Gate H decision.

## Rules

- **Sample:** all F1 reserve pairs that pass the X400 checks. `eval/f1_ext_pairs.txt`
  = `eval/f1_reserve.txt` without `Prob106_always_nolatches__case_value__L13`
  (dropped at build). 27 pairs, none selected manually.
- **Conditions:** K1 and K4 at X400 only.
- **Same as F1:** model (`qwen3.8:latest`, digest `aaee06c39dcf`), thinking off,
  seed 42, temperature 0, prompt, guard v2 (after smoke-test corrections), 5-reply
  budget, counting rules.
- **Results:** `results/v3/f1_ext/`.
- **Reporting:** the 27 pairs are reported separately, then combined with F1 into 47.
  Metrics: pass, PASS on the first reply, PASS that touches the bug line, exact
  McNemar K4 vs K1, and the final judge.
- **Gate H is not reopened** (still “continue”). This result only sets the next
  order:

| Combined 47 pairs | Next step |
|---|---|
| K4 − K1 ≥ 10 points | F3 (Agent A v3) directly |
| K4 − K1 < 10 points | X800 and/or a variant where the bug does not directly write the output, before F3 |

The 10-point threshold was chosen before the run: half the distance between the
Gate H threshold (15) and zero is still considered “there is room”. It only sets
priority, not a research claim.

## Commands

```
python scripts/run_f1.py --pairs-file eval/f1_ext_pairs.txt --out results/v3/f1_ext --tiers X400 --conditions K1,K4
python scripts/f1_report.py --out results/v3/f1_ext
```
