# eval/

Evaluation scripts, pair manifests, Agent A caches, and frozen samples.

## Scripts

| File | Function |
|---|---|
| `agent_a_v3_eval.py` | `cache`, `soundness`, `eval`, `tune` for Agent A v3 |
| `localizer_eval.py` | Agent A v1 evaluation (dev/heldout/random/no-rules) |
| `gate2_report.py` | GATE 2 report (v1) |
| `phase8_report.py` | Phase 8 report (v1) |
| `statements.py` | Statement/line utilities |

## Frozen Agent A files

| File | Content |
|---|---|
| `agent_a_v3_freeze.json` | Historical freeze commit, weights, rule (unfrozen 2026-12-07) |
| `agent_a_v3_tune.json` | Weight-grid result |
| `agent_a_v3_tune_eval.json` | Tuning evaluation |
| `agent_a_v3_heldout_S.json` | Heldout S result |
| `agent_a_v3_heldout_X400.json` | Heldout X400 result |

## Pair manifests

| File | Content |
|---|---|
| `f1_pairs.txt`, `f1_reserve.txt`, `f1_ext_pairs.txt`, `f1_x400_build.txt` | F1 samples and build list |
| `f4_pairs.txt` | 40 F4 pairs, miss/hit strata |
| `f6_inti_pairs.txt`, `f6_o_pairs.txt`, `f6_r_pairs.txt` | F6 samples |
| `f6_benchmark_sha256.json` | Frozen hashes for F6 |
| `k3_dev_pairs.txt` | 47 K3 dev pairs |
| `a3_heldout_x400_build.txt`, `a3_tune_x400_build.txt` | X400 build lists |
| `gate2_pairs.txt`, `gate2_stress_pairs.txt` | GATE 2 manifests |
| `model_compare_pairs.txt` | Model comparison |
| `phase8_pairs.txt`, `phase8_miss_pairs.txt` | Phase 8 manifests |

## Caches

`a3_cache/<tier>/` stores simulation logs used as Agent A input: 737 S, 47 X400,
386 X400_tune, 238 X400_heldout. See `a3_cache/README.md`.

## Results from v1 evaluation

`localizer_eval_pairs.csv` and `localizer_eval_summary.txt` are Agent A v1 outputs.
Do not quote dev or all-737 numbers; see FACTS §5.
