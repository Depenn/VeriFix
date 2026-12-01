# F6 Core

- Pairs: `eval/f6_inti_pairs.txt` (40 heldout, 22 problems).
- Tiers: S, X150_heldout, X400_heldout.
- Conditions: S: K0/K1/K3/K4; X: K1/K3/K4.
- Rows: 400, 0 LIMIT.
- Report: `f6_report.json`, `f6_report.md`, `f6_report_stdout.txt`.

Command:

```bash
python scripts/run_f1.py --pairs-file eval/f6_inti_pairs.txt --out results/v3/f6_inti \
  --tiers S,X150_heldout,X400_heldout --conditions K0,K1,K3,K4
python scripts/f6_report.py --out results/v3/f6_inti
```

Headline (% correct): S K0 62.5 / K1 90.0 / K3 90.0 / K4 97.5; X150 K1 70.0 / K3
75.0 / K4 90.0; X400 K1 67.5 / K3 70.0 / K4 80.0. Details:
`Documentation/F6/Pelaksanaan.md`.

`*_best.sv` is not committed. Replay offline to recreate it before re-judging.
