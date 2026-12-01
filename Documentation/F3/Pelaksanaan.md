# F3: Agent A v3 (25 November 2026)

Evidence-based localization from simulation (Blueprint v3 §4.2). No model calls.

## Design (`src/agent_a_v3.py`)

- **Input is only code + simulation log.** Enforced by
  `tests/test_agent_a_v3.py`: function signature and no access to `data/injected`,
  `meta.json`, or `_ref.sv`.
- **Fragment** = one `assign`, one `always`/`initial` block, or one declaration
  (parser `tools/stitch.py`). Declarations are candidates because 9 of 737 bugs are
  in declarations.
- **Read/write graph per fragment:**
  - Writes = left-hand side of the **first** assignment operator in each statement.
  - Declarations with an initializer (`wire e = {...};`) are read as assignments.
  - Our own parser, not Yosys: 156/156 references and 737/737 pairs parse, so the
    “Yosys vs tokenizer” test was unnecessary.
- **Candidates** = intersection of the backward cones of all failing outputs (read
  from `Hint:` lines in the full log). If the intersection is empty, the union is
  used.
- **Score:** A1 Ochiai (each output = one “test”), A2 distance to the nearest failing
  output, A4 lint. A3 (time) was not built.
- **Lint rules L1–L4 were fixed before seeing results:** blocking assignment in a
  clocked block, nonblocking in a combinational block, incomplete sensitivity list,
  duplicate `case` label.

## Graph soundness

With one bug, the bug fragment must be in the cone of **every** failing output.

| Set | Result |
|---|---|
| S (737) | **737/737** |
| X400 F1 (47) | **47/47** |
| X400_tune (386) | **386/386** |
| X400_heldout (238) | **238/238** |

The first version was only 717/737, because declarations with an initializer were
not counted as reading anything (Prob068 `wire enable = {q...}`, Prob156
`wire done_counting = ...`). Fixed before tuning.

## Tuning (dev only)

- **Data:** `data/stitched/X400_tune`, 386 dev pairs outside the 48 F1 pairs
  (`eval/a3_tune_x400_build.txt`, from 411; 25 dropped because random stimulus did
  not trigger the bug).
  - F1 pairs are not used, because their K1/K4 results are already known.
  - The data is not committed (37 MB). It can be rebuilt deterministically with
    `python tools/build_tier_x.py --lines 400 --pairs-file eval/a3_tune_x400_build.txt --out data/stitched/X400_tune`.
- **Grid** {0; 0.5; 1; 2}³, target fragment MRR then Top-1
  (`eval/agent_a_v3_tune.json`).
- **The peak is flat:** 21 combinations have the same value (MRR 0.921). The
  simplest one with lint = 0 was chosen: **Ochiai 1, distance 1, lint 0.**
- **Lint contributes nothing** (with lint 1: MRR 0.919), so its weight is 0. This
  also avoids a rule that looks like an operator fingerprint.
- **Frozen** at commit `50072b9` (`eval/agent_a_v3_freeze.json`).
  `tests/test_agent_a_v3.py` fails if `src/agent_a_v3.py` or `tools/stitch.py`
  changes after that.

## Results

Fragment-level Top-k and MRR. Ties are counted with random order (expected rank).
“Direct writer” = the fragment that directly writes the failing output, i.e. the
information K1 already receives from testbench hints.

### Dev, X400_tune (386, used for tuning)

| | Top-1 | Top-3 | MRR |
|---|---|---|---|
| v3 | 87.2% | 96.9% | 0.921 |
| v3 without distance | 81.6% | 94.2% | 0.884 |
| Cone only | 50.4% | 76.6% | 0.660 |
| Direct writer | 67.5% | 82.6% | 0.761 |
| v1 | 27.7% | 43.5% | 0.396 |
| Random | 1.2% | 3.6% | 0.060 |

### Heldout, run once after freezing

**X400_heldout** (238 pairs Prob128–156, fillers from dev; 34 dropped at build: 31
bugs not triggered by random stimulus, 3 non-standard specs):

| | Top-1 | Top-3 | Top-5 | MRR | Candidate (median lines) |
|---|---|---|---|---|---|
| **v3** | **58.8%** | **81.0%** | **92.5%** | **0.721** | 28 of 253 (11%), bug always inside |
| v3 without Ochiai | 58.8% | 80.2% | 92.1% | 0.717 | |
| v3 without distance | 48.4% | 73.9% | 88.0% | 0.643 | |
| Cone only | 25.0% | 53.7% | 71.1% | 0.448 | |
| Direct writer | 44.4% | 54.9% | 58.7% | 0.517 | |
| v1 (regex) | 29.0% | 48.7% | 55.9% | 0.420 | |
| Random | 1.2% | 3.6% | 6.0% | 0.060 | |

K3 escalation ladder:

| Step | Probability the bug is inside | Median lines |
|---|---|---|
| Fragment 1 | 58.8% | 1 |
| Top three | 81.0% | 6 |
| Whole cone | 100% | 28 |
| Whole module | 100% | 253 |

**S heldout** (272):

| | Top-1 | Top-3 | MRR | Top-1 line |
|---|---|---|---|---|
| v3 | 59.3% | 79.0% | 0.717 | 28.9% |
| Direct writer | 55.9% | 70.4% | 0.670 | |
| **v1** | **71.7%** | **94.5%** | **0.833** | **48.9%** (official v1 number) |
| Random | 29.3% | 57.6% | 0.488 | |

### Per operator, fragment Top-1 heldout

| Operator | n (X400) | v3 | Direct writer | v1 | n (S) | v3 | v1 |
|---|---|---|---|---|---|---|---|
| `if_negate` | 61 | 0.37 | 0.27 | 0.56 | 68 | 0.42 | 0.94 |
| `logic_invert` | 52 | 0.79 | 0.60 | 0.00 | 54 | 0.80 | 0.80 |
| `cmp_flip` | 48 | 0.70 | 0.53 | 0.06 | 59 | 0.66 | 0.25 |
| `case_value` | 29 | 1.00 | 0.76 | 0.97 | 31 | 1.00 | 1.00 |
| `posedge_to_negedge` | 23 | 0.18 | 0.09 | 0.04 | 26 | 0.16 | 0.73 |
| `op_swap` | 18 | 0.47 | 0.40 | 0.06 | 25 | 0.58 | 0.56 |
| `width_truncate` | 5 | 0.00 | 0.00 | 0.40 | 5 | 0.00 | 1.00 |
| `nonblocking_to_blocking` | 2 | 0.50 | 0.50 | 0.00 | 4 | 0.25 | 1.00 |

## How to read this

1. **In long modules, v3 is far above v1** (Top-1 58.8% vs 29.0%) **and above the
   “direct writer”** (+14.4 Top-1, +26 Top-3). So v3 provides location information
   that K1 does not already get from testbench hints.
2. **In short modules, v1 wins.** This was expected from blueprint §4.2: v1 rules
   recognize our own operator patterns, and short modules have few fragments.
3. **v3 is weak for bugs far from the output** (`posedge_to_negedge` 18%,
   `if_negate` 37%, `width_truncate` 0%). The distance layer prioritizes fragments
   near the output, while these bugs are in state registers or declarations. The
   cone always contains the bug, so the “whole cone” ladder step covers them.
4. Heldout is harder than dev (Top-1 58.8% vs 87.2%), because heldout problems have
   more FSMs and larger modules (median 7 fragments at S heldout vs 1 at dev). The
   heldout split is not random (FACTS §5).
5. Ochiai barely adds over distance; lint adds nothing at all.

## Reproduction

```
python eval/agent_a_v3_eval.py cache --tier S          # and X400, X400_tune, X400_heldout
python eval/agent_a_v3_eval.py soundness --tier S
python eval/agent_a_v3_eval.py tune --out eval/agent_a_v3_tune.json
python eval/agent_a_v3_eval.py eval --tier X400_heldout --split heldout   # needs eval/agent_a_v3_freeze.json
```

## Checks after the result (25 November)

**Negative control** (X400_tune, dev, 386 pairs; heldout not used again): v3 is
given the simulation log of a different pair.

| Log | Top-1 | Top-3 | MRR |
|---|---|---|---|
| Correct log | 87.2% | 96.9% | 0.921 |
| Other pair’s log | 1.5% | 4.0% | 0.063 |
| No log | 1.2% | 3.6% | 0.060 |

Without correct evidence, v3 falls to random guessing (1.2%). So v3’s ability comes
from reading simulation evidence, not from leaked structure or bug position in the
stitched module.

**Small heldout contamination that must be admitted:**
- The first graph soundness test ran on all 737 S pairs, including heldout.
- Its failures (20 pairs) included Prob068 (dev, 8 pairs) and Prob156 (heldout,
  12 pairs).
- The fix is generic (declarations with initializers are counted as reading) and was
  also triggered by dev problem Prob068. No weight or scoring rule was changed
  because of heldout.
- Going forward, soundness tests for development run on dev only.

**Interpretation limit:** absolute numbers depend on how Tier X is assembled, which
is shallow (FACTS §9 no. 12). Comparisons between methods on the same benchmark are
still valid.
