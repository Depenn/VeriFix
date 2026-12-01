# F6 Tier O

- Pairs: `eval/f6_o_pairs.txt` (30, 5 per new operator).
- Tiers: OS, OX400.
- Conditions: K1, K3.
- Rows: 120, 0 LIMIT.
- Report: `f6_report.json`, `f6_report.md`, `f6_report_stdout.txt`.
- Judge robustness: `f6_robust.md`, `judge_robust.json`.

Command:

```bash
python scripts/run_f1.py --pairs-file eval/f6_o_pairs.txt --out results/v3/f6_o \
  --tiers OS,OX400 --conditions K1,K3
python scripts/f6_report.py --out results/v3/f6_o
```

Result: OS K1 20 / K3 19; OX400 K1 12 / K3 13. No detected difference.
The 1 Dec robustness check matches the official cells; formal without a wall-clock
limit gave 34 EQUIVALENT, 30 UNKNOWN, 1 DIFFERENT.

Core and Tier R robustness are still pending.
