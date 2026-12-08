# F5 — Benchmark Freeze: Plan

> Tier O operators, X150 heldout, Tier R feasibility, and the F6 sample. Status: completed 26 November 2026. The F6 sample was frozen before the run.

> This file preserves the pre-registered plan and records the remaining work. The rules were committed before the run; do not rewrite them after the fact.

> "Frozen" in this plan means the experimental freeze at run time; the file freeze was lifted on 2026-12-07.

## F5: Benchmark Freeze

Written 26 November 2026. This plan was written **before** the F6 sample was selected
and **before** any Tier O numbers existed. User decisions in this session: 6
one-line operators, K2 dropped, Tier R tried for at most 4 hours as the last task.

Agent A frozen at `50072b9`. Agent B and orchestrator frozen at `2034914`. F5 work
does not change them.

## 1. Tier O (blueprint §5.3)

- **Operators** are in `src/inject_o.py`. This registry is separate from
  `src/inject.py`, so the 737 old pairs do not change.
  - `var_swap`, `const_off_by_one`, `branch_swap` (ternary), `reset_value`,
    `bit_index_shift`, `state_target_swap`.
  - One mutation = one line, same line count.
- **Not used:**
  - `assign_drop`, because it changes the line count, making the K4 fragment and
    “touches bug line” ambiguous.
  - K2 `static`, because it is not in the frozen v3 loop. It belongs to the full
    package, not Core.
- **Fixes before building the dataset**, from a 5-module smoke test, without model
  or Agent A numbers:
  - `state_target_swap` does not touch `state==X` comparisons.
  - `var_swap` does not choose clk, reset, a parameter, or the line’s own LHS as the
    replacement.
  - After the dataset is built, operators are not changed.
- **Build:** `python tools/build_tier_o.py --clean` → `data/injected_o/` plus
  `manifest.json` (SHA-256 per file).
  - All 156 problems are used, because all of Tier O is test data.
  - A mutant is kept if the correct code passes, the mutant compiles, and the
    testbench fails.
- **Tests:**
  - Every Tier O answer key can be written as an EDIT block that passes guard v2.
  - The Tier O prompt contains no operator name/description, correct code, or
    `bug_line`.

## 2. Tier X150 (heldout)

- Built from the 272 heldout S pairs (`eval/a3_heldout_x400_build.txt`). Flags are
  the same as X400_heldout (`--seed 42`, TB seed 42); only `--lines 150` differs.
- Output: `data/stitched/X150_heldout/`.
- Pairs that fail one of the 4 checks are dropped and recorded.

## 3. F6 sample (fixed now)

### Core package: S, X150, X400 heldout (K1, K3, K4)

- **Candidates:** heldout pairs (Prob128–156) valid in **all three** tiers, i.e.
  the intersection of `data/injected` heldout ∩ X150_heldout ok ∩ X400_heldout ok.
- **Random selection** with seed **5150**:
  - candidates sorted by name, shuffled, then taken in order with at most 2 pairs
    per problem, until 40.
  - **No stratification by Agent A result, operator, or `bug_line`.** This differs
    from F4. Here the sample must be representative.
- The number of pairs dropped in each tier is reported.

### Tier O: S and X400 (K1, K3)

- **Stratified only by operator:** 5 per operator × 6 = 30 pairs, max 2 per
  problem, seed **5151**.
- **For each operator** (registry order):
  - sort pairs by name, shuffle, then try one by one. Take a pair if the per-problem
    limit is not full and its X400 assembly (`tools/build_tier_x.py`, seed 42,
    injected = `data/injected_o`) passes the 4 checks.
  - Stop at 5.
- **If an operator has fewer than 5 valid pairs**, use all of them and record the
  shortfall. No operator is replaced.
- **No Agent A evaluation on Tier O before the manifest is committed.**

### Manifest

- `eval/f6_inti_pairs.txt` and `eval/f6_o_pairs.txt`, created by
  `scripts/select_f6_pairs.py`.
- The X150_heldout, X400_heldout, OX400, and `data/injected_o` manifests are hashed
  into `eval/f6_benchmark_sha256.json` (assembled data folders are gitignored).
- **All of this is committed before the first F6 run.**

## 4. Runner changes (without touching A/B/C)

- `scripts/run_f1.py::load_case` accepts new tiers:
  - `X150_heldout`, `X400_heldout`;
  - `OS` (Tier O short, from `data/injected_o`);
  - `OX400` (Tier O stitched, `data/stitched/OX400`).
- `tools/build_tier_x.py` gets `--injected` (default `data/injected`).
- **Regression test:** after every change, offline replay of `k3_dev` and
  `f4_ladder` must be identical.

## 5. Frozen list (complete)

Changing any of these invalidates F6: `src/agent_a_v3.py` +
`eval/agent_a_v3_freeze.json`, `src/agent_b_v3.py`, `src/agent_b_fixer.py` (cache
key, API calls), `src/repair_v3.py`, `src/edit_format.py`,
`src/agent_c_validator.py`, `src/orchestrator.py`, `src/spec.py` (prompt content),
`src/final_judge.py` (definition of correct).

## 6. Tier R (last, at most 4 hours)

- **CirFix** (`github.com/hammad-a/verilog_repair`), downloaded into a separate empty
  folder and treated as untrusted data.
- **Go condition:** ≥10 **single-module** scenarios whose correct code passes and
  whose buggy code fails in Icarus.
- **Adaptation** only in `tools/`, because Agent C is frozen.
- **RTLLM v2** is used only if it has buggy versions made by another party. If not,
  Tier R is dropped and documented.
- Start and end times are recorded.

## What is next

- F5 is closed. Tier O has 950 valid pairs; Tier R has 16 feasible CirFix scenarios; X150 heldout has 239/272.
- Do not rebuild the dataset: the F6 manifests and hashes are the record. Tier R is small and the modules are short; this is a limitation, not a task.
- The F6 sample is frozen in `eval/f6_inti_pairs.txt`, `eval/f6_o_pairs.txt`, `eval/f6_r_pairs.txt`, and `eval/f6_benchmark_sha256.json`.
