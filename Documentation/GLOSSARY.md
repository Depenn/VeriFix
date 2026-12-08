# Glossary

> Status: active reference. This file explains names that are kept short in code
> and result folders. It does not replace `VERIFIX-FACTS.md`.

## 1. What “X400” means

`X` means **stitched**: a target bug is placed inside a larger module assembled
from reference modules of other VerilogEval problems. The number is the target
module size in lines.

- `X150` = stitched module of about 150 lines.
- `X400` = stitched module of about 400 lines.
- `X800` = planned, not run in F6.
- `OX400` = Tier O bug (new mutation operator) placed in a stitched 400-line module.

The exact rules for stitching and the four mandatory checks are in
`Documentation/F1/Plan.md` (rules were registered before the run) and
`Documentation/F5/Plan.md`. The code is `tools/stitch.py`,
`tools/build_tier_x.py`, and `tools/gen_diff_tb.py`.

## 2. Benchmark tiers

| Code | Human-readable name | Meaning | Module length |
|---|---|---|---|
| `S` | original source tier | One injected bug in the original VerilogEval problem | median 38 lines (17–78) |
| `X150_heldout` | stitched 150-line, held-out | Same bug in a stitched ~150-line module, problems Prob128–156 | median 171 lines (152–187) |
| `X400` | stitched 400-line, development | Stitched ~400-line module, development problems Prob001–127 | ~400 lines |
| `X400_tune` | stitched 400-line, development tuning | 386 development pairs used only to tune Agent A | ~400 lines |
| `X400_heldout` | stitched 400-line, held-out | 238 held-out pairs Prob128–156 | median 443 lines (418–462) |
| `OS` | Tier O short | New mutation operator in the original module | S-size |
| `OX400` | Tier O stitched 400-line | New mutation operator in a stitched module | ~400 lines |
| `R` | Tier R CirFix | Human-planted defects from the CirFix benchmark (16 scenarios) | 16–102 lines |

Counts and results: `VERIFIX-FACTS.md` §5 and §7.

## 3. Repair conditions

| Code | Name | What the fixer sees | What may be edited |
|---|---|---|---|
| `K0` | regenerate | Specification only; after reply 1, its own best module + simulator feedback | Whole module (rewritten) |
| `K1` | no location | Specification, full numbered module, simulator feedback, rejected history | Whole module |
| `K2` | static regex | Agent A v1 suspect lines | Dropped before F6 |
| `K3` | evidence + ladder | As K1, plus Agent A v3 candidate ranges | Top-1 fragment → top-3 → cone → whole module |
| `K3v2` | ladder variant | As K3, plus expansion on out-of-region edits and repeat offset | Tested in F4; negative result |
| `K4` | oracle location | As K1, plus the fragment that contains `bug_line` | Only that fragment |

`K4` is an upper bound, not a product condition. `K1` is the baseline.
`K3` is the proposed condition.

## 4. Verification terms

| Term | Meaning |
|---|---|
| **pass** | The feedback testbench reports `Mismatches: 0 in N samples` |
| **correct** | Pass + fresh stimulus (seeds 7001–7003) + Yosys verdict is not `DIFFERENT` |
| **false pass** | Pass but not correct |
| **EQUIVALENT** | Yosys proved equivalence (legacy label `SETARA` in old result files) |
| **DIFFERENT** | Yosys found a counterexample (legacy label `BEDA`) |
| **UNKNOWN** | Yosys could not decide within the step/time budget; counted as “not DIFFERENT” (legacy label `TAK-TAHU`) |
| **cone** | Backward dependency set from the failing outputs to the fragments that can drive them |
| **fragment** | One `assign`, one `always`/`initial` block, or one declaration |
| **ladder** | K3 escalation: top-1 → top-3 → whole cone → whole module |

## 5. Dataset naming

`data/injected/<problem>__<operator>__L<line>.json`

- `problem` = VerilogEval problem name, e.g. `Prob012_xnorgate`.
- `operator` = mutation operator, e.g. `logic_invert`.
- `L<line>` = 1-based bug line in the buggy module.

Tier X pair folders use the same name under `data/stitched/<tier>/`.
Tier R folders use the CirFix scenario name under `data/tier_r/`.

## 6. Documentation phase names

`F1` … `F7` are work phases from Blueprint v3, not calendar weeks. `F1` is the
zero experiment, `F2` the final judge, `F3` Agent A v3, `F4` Agent B v3 and the
ladder, `F5` benchmark freeze, `F6` the main experiment, `F7` report and demo.

The old `Documentation/Week 1–8/` folders were v1 work phases and have been
removed from the working tree; see `Documentation/ARCHIVE.md`.
