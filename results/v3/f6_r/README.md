# F6 Tier R

- Pairs: `eval/f6_r_pairs.txt` (16 CirFix human-planted scenarios).
- Tier: R.
- Conditions: K1, K3.
- Rows: 32, 0 LIMIT.
- Report: `f6_report.json`, `f6_report.md`, `f6_report_stdout.txt`.

Command:

```bash
python scripts/run_f1.py --pairs-file eval/f6_r_pairs.txt --out results/v3/f6_r \
  --tiers R --conditions K1,K3
python scripts/f6_report.py --out results/v3/f6_r
```

Result: K1 8/16 = K3 8/16, identical pairs. Modules are short (16–102 lines), so this
tier tests bug type, not length. Details: `Documentation/F6/Pelaksanaan.md`.
