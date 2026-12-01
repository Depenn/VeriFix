# F4 — ladder test

- Pairs: `eval/f4_pairs.txt` (40 X400_tune dev: 20 miss, 20 hit).
- Tier: X400_tune.
- Conditions: K3 v1, K3v2, K1.
- Rows: 120.
- Report: `f4_report.json`, `f4_report.md`.

Command:

```bash
python scripts/run_f1.py --pairs-file eval/f4_pairs.txt --out results/v3/f4_ladder \
  --tiers X400_tune --conditions K3,K3v2,K1
python scripts/f4_report.py --out results/v3/f4_ladder
```

Decision: v1 kept; v2 reported as a negative result. Details:
`Documentation/F4/Pelaksanaan.md`.
