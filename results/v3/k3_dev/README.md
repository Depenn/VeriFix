# K3 quick test (dev)

- Pairs: `eval/k3_dev_pairs.txt` (47 X400 dev).
- Tier: X400.
- Condition: K3 (Agent A v3 + ladder v1).
- Rows: 47.
- Report: `report.json`, `report.md`.

Command:

```bash
python scripts/run_f1.py --pairs-file eval/k3_dev_pairs.txt --out results/v3/k3_dev \
  --tiers X400 --conditions K3
```

K3 45/47 vs K1 41 vs K4 46. Details: `Documentation/F3/K3-Pelaksanaan.md`.
