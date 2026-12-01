# F4 replay of k3_dev

Offline replay of `results/v3/k3_dev` from cache, used to prove that the runner and
cache reproduce identical records after F4 changes.

- Rows: 47.
- Result: 47/47 records identical, no model call.
- Test: `tests/test_repair_v3.py::test_replay_from_cache_gives_identical_record`.

Command pattern:

```bash
cp -r results/v3/k3_dev /tmp/replay_k3
python scripts/run_f1.py --pairs-file eval/k3_dev_pairs.txt \
  --out /tmp/replay_k3 --tiers X400 --conditions K3 --offline
```
