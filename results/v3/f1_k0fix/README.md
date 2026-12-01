# F1 K0 rerun after the loop fix

- Pairs: `eval/f1_pairs.txt` (20 dev).
- Tier: S.
- Condition: K0 `regen`.
- Rows: 20.
- Result: 16/20 correct.

Command:

```bash
python scripts/run_f1.py --pairs-file eval/f1_pairs.txt --out results/v3/f1_k0fix \
  --tiers S --conditions K0
```

This is the K0 number used in the F1 report, because it follows the written rule
(“after reply 1: its own best module + simulator feedback”). Details:
`Documentation/F1/Pelaksanaan.md`.
