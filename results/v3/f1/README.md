# F1 — zero experiment

- Pairs: `eval/f1_pairs.txt` (20 dev).
- Tiers: S, X400.
- Conditions: K0, K1, K4.
- Rows: 100.
- Report: `report.json`, `report.md`.

Command:

```bash
python scripts/run_f1.py --pairs-file eval/f1_pairs.txt --out results/v3/f1 \
  --tiers S,X400 --conditions K0,K1,K4
```

**Note:** the K0 row in this folder came from the old loop (commit `0219f74`). The
correct K0 result is in `results/v3/f1_k0fix/`. Do not rerun K0 here; it would
overwrite `summary.csv`.

Details: `Documentation/F1/Pelaksanaan.md`. Numbers: `VERIFIX-FACTS.md` §5/§7.
