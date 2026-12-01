# results/

## `v3/`: official v3 results

All Blueprint v3 runs are written under `results/v3/`. `scripts/run_pipeline.py`
refuses to write there unless `FIXER_BACKEND` is `http` (`src/official_run.py`,
`tests/test_official_run.py`).

Each run folder contains:

| File | Meaning |
|---|---|
| `summary.csv` | One row per pair × condition |
| `run_config.json` | Model, digest, seed, conditions, pairs file |
| `report.json` / `f6_report.json` | Metrics and comparisons |
| `<tier>_<condition>/fix_*.json` | Model replies (cache) |
| `<tier>_<condition>/run_*.json` | Per-pair step record |

**Candidate sources are not committed.** `*_best.sv` and `iter*.sv` are created
during a run. To re-judge or regenerate a report, replay from cache first:

```bash
cp -r results/v3/<run> /tmp/replay_<run>
FIXER_BACKEND=http python scripts/run_f1.py \
  --pairs-file <manifest> --out /tmp/replay_<run> \
  --tiers <tier> --conditions <condition> --offline
python scripts/f1_report.py --out /tmp/replay_<run>
```

`f1_report.py` / `f6_report.py` also run the final judge (Yosys + fresh stimulus).

## Kept historical evidence

| Path | What it is |
|---|---|
| `tb_hashes.json` | 312 hashes (156 testbenches + 156 references), used by `tools/tb_guard.py` |
| `f2_judge_selfcheck.json` | F2 final-judge self-check |
| `f2_evidence_check.json` | F2 evidence-package check |
| `v3_*_run.log` | Raw run logs |

## Removed v1 results

The v1 result folders were removed from the working tree on 1 Dec 2026. The numbers
remain in `VERIFIX-FACTS.md` §5, and the files remain in git history. See
`Documentation/ARCHIVE.md` for the last commit and the full list.
