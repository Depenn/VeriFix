# scripts/

Runners, report generators, and sample selectors.

## v3 runner

| File | Function |
|---|---|
| `run_f1.py` | Official v3 harness: tiers, K0/K1/K3/K3v2/K4, digest check, cache, `--offline`, `--resume` |
| `f1_report.py` | F1 report + final judge + McNemar |
| `f4_report.py` | F4 report per stratum |
| `f6_report.py` | F6 cells, McNemar, cluster bootstrap, dilution curve |
| `f6_robust_judge.py` | Re-judge every PASS without a Yosys wall-clock limit |
| `check_docs.py` | Check required READMEs, relative links, forbidden README locations, and data counts |

## Report and figures

| File | Function |
|---|---|
| `f7_tables.py` | English tables in `Documentation/F7/tables/` from `f6_report.json` |
| `f7_figures.py` | Dilution, comparison, and localization figures |
| `f2_judge_selfcheck.py` | Reference vs reference and buggy vs reference formal check |
| `f2_evidence_check.py` | Evidence-package check for 737 pairs |

## Sample selectors

| File | Function |
|---|---|
| `select_f1_pairs.py` | 20 F1 pairs + reserves |
| `select_f4_pairs.py` | 40 F4 pairs, miss/hit strata |
| `select_f6_pairs.py` | 40 Core + 30 Tier O pairs and frozen hashes |
| `select_gate2_pairs.py` | 30 GATE 2 pairs (v1) |
| `select_model_compare_pairs.py` | 10 model-comparison pairs (v1) |
| `select_phase8_pairs.py` | 40 phase-8 pairs (v1) |
| `select_phase8_miss_pairs.py` | Hard phase-8 pairs (v1) |

## v1 / historical

| File | Function |
|---|---|
| `run_pipeline.py` | v1 harness (A→B→C, escalation, hard limits) |
| `audit_validator.py` | v1 false-PASS audit |
| `leak_ablation.py` | v1 spec-leak ablation |
| `compare_backends.py` | v1 backend comparison |
| `x_tier_cone_stats.py` | Tier X cone statistics |

v1 scripts are kept for reproduction. They are not used for official v3 numbers.

## Common commands

```bash
python scripts/run_f1.py --pairs-file eval/f1_pairs.txt --out results/v3/f1 --tiers S,X400 --conditions K0,K1,K4
python scripts/f6_report.py --out results/v3/f6_inti
python scripts/f7_tables.py
python scripts/f7_figures.py
```
