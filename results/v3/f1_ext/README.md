# F1 extension

- Pairs: `eval/f1_ext_pairs.txt` (27 reserve X400 dev pairs).
- Tier: X400.
- Conditions: K1, K4.
- Rows: 54.
- Report: `report.json`, `report.md`.

Command:

```bash
python scripts/run_f1.py --pairs-file eval/f1_ext_pairs.txt --out results/v3/f1_ext \
  --tiers X400 --conditions K1,K4
```

Combined with F1 (47 pairs): K1 41 vs K4 46, +10.6 points, McNemar p = 0.125.
Details: `Documentation/F1/Perluasan-Pelaksanaan.md`.
