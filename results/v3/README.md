# results/v3/

Official Blueprint v3 runs. Only `http` runs are allowed here.

| Run | Purpose | Rows |
|---|---|---|
| `f1/` | F1 zero experiment, 20 dev pairs | 100 |
| `f1_ext/` | F1 extension, 27 reserve X400 pairs | 54 |
| `f1_k0fix/` | K0 rerun after the loop fix | 20 |
| `k3_dev/` | K3 quick test, 47 X400 dev pairs | 47 |
| `f4_ladder/` | K3 v1 vs K3v2 vs K1, 40 pairs | 120 |
| `f4_replay_k3dev/` | Offline replay check | 47 |
| `f5_replay_k3dev/` | F5 replay summary | 47 |
| `f5_replay_f4/` | F5 replay summary | 120 |
| `f6_inti/` | F6 Core: S/X150/X400 | 400 |
| `f6_o/` | F6 Tier O: OS/OX400 | 120 |
| `f6_r/` | F6 Tier R: CirFix | 32 |

## File naming

`<tier>_<condition>/fix_*.json` = model replies (cache). `run_*.json` = per-pair
record. `summary.csv` = one row per pair × condition. `run_config.json` = model,
digest, seed, conditions.

`*_best.sv` and `work/` are not committed. Replay from cache to recreate them before
re-judging:

```bash
cp -r results/v3/<run> /tmp/replay_<run>
FIXER_BACKEND=http python scripts/run_f1.py \
  --pairs-file <manifest> --out /tmp/replay_<run> \
  --tiers <tier> --conditions <condition> --offline
```

Do not mix v1 results with this folder. See `Documentation/ARCHIVE.md` for removed
v1 runs.
