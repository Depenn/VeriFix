# F5 — Benchmark Freeze: Done

> Tier O operators, X150 heldout, Tier R feasibility, and the F6 sample. Status: completed 26 November 2026. The F6 sample was frozen before the run.

> `VERIFIX-FACTS.md` is the only number source. This file records the phase; it does not replace FACTS.

## F5: Benchmark Freeze (Results)

Done 26 November 2026 according to `Plan.md` (commit `cd05341`, written before the
sample and numbers).

- **Agent A** (`50072b9`) and **Agent B + orchestrator** (`2034914`) were not changed.
- **No model calls** and **no Agent A evaluation** on Tier O or Tier R during F5.

## Tier O

- **950 valid pairs** from 156 problems (`data/injected_o/`, `manifest.json`).
  - Per operator: var_swap 316, const_off_by_one 246, state_target_swap 174,
    branch_swap 131, bit_index_shift 45, reset_value 38.
  - Dropped: 20 due to compile failure, 15 because they passed the testbench (not a
    bug).
- **Operators were not changed after the dataset was built.** Two fixes were made
  before that, from a 5-module smoke test: `state_target_swap` does not touch
  comparisons, and `var_swap` does not choose clk/reset/LHS as the replacement.
- **Tests:**
  - All 950 Tier O answer keys + 30 OX400 can be written as one EDIT block inside
    the oracle fragment that passes guard v2.
  - The Tier O prompt contains no operator, description, detail, correct code, or
    problem name.
- **Leak test finding:**
  - 4 VerilogEval “debug” problems (Prob062, Prob123, Prob131, Prob132) put code in
    their spec, so the correct lines can be seen in the Tier S prompt. This also
    applies to 9 old S pairs (3 heldout).
  - These problems cannot be assembled into Tier X, so they **never enter the F6
    sample**, and a test enforces this.
  - For old Tier S numbers, this is a limitation note.

## Tier X150 heldout

- **239/272 valid** (`data/stitched/X150_heldout/`, same flags as X400_heldout).
- Dropped: 30 because the bug did not trigger a mismatch or another output also
  failed, and 3 because the spec was non-standard.

## F6 sample (frozen, `cea96fc`)

| Package | File | Content |
|---|---|---|
| Core (K1, K3, K4 × S, X150, X400) | `eval/f6_inti_pairs.txt` | 40 random heldout pairs (seed 5150) from 230 valid in all three tiers. 22 problems (18 problems with 2 pairs, 4 with 1). Operators: if_negate 12, cmp_flip 10, logic_invert 6, case_value 5, posedge_to_negedge 4, rest 1 |
| Tier O (K1, K3 × OS, OX400) | `eval/f6_o_pairs.txt` | 30 pairs, 5 per operator (seed 5151), from 25 problems (14 pairs from heldout problems). 5 candidates failed the OX400 assembly and were replaced by rule |
| Tier R (K1, K3) | `eval/f6_r_pairs.txt` | 16 CirFix scenarios, all (no sampling) |

- SHA-256 of each sample file is in `eval/f6_benchmark_sha256.json`.
  `select_f6_pairs.py` checks that assembled files on disk match the manifest.
- `.gitattributes` keeps `data/injected*` LF, so hashes do not change on checkout.

## Tier R (CirFix): **feasible, 16/21 scenarios**

- 4-hour limit. Work started 18:27 and finished in under 1 hour.
- **Source:** `github.com/hammad-a/verilog_repair`, branch `iverilog`, MIT licence.
  - The repo was extracted to a scratch folder and no repo script was executed.
  - A normal checkout failed on Windows because log file names contained `:`, so
    files were taken with `git show`.
- **Scenarios:** files made by three experts (`*_wadden_*`, `*_kgoliya_*`,
  `*_ssscrazy_*`) from 7 single-module projects, 21 total.
- **4-check result** (`tools/tier_r_cirfix.py`, `data/tier_r/manifest.json`):
  - **16 pass:** decoder 2, first_counter 3, flip_flop 2, fsm_full 3, lshift_reg 3,
    mux_4_1 3.
  - **5 fail:**
    - sdram_controller 3: parameterized width and `inout` ports, not supported by
      the one-`TopModule` pipeline.
    - decoder kgoliya1: buggy code does not compile. The CirFix authors wrote “Not
      usable for our experiments”.
    - fsm_full wadden2: random stimulus does not trigger the bug, although the
      original CirFix testbench distinguishes it.
- **Original CirFix testbench** in Icarus distinguishes correct and buggy code in
  15/16 passing scenarios. The exception is fsm_full ssscrazy1: the original
  testbench does not distinguish them, but our differential testbench does.
- **Mechanical adaptation** (same for correct and buggy code, only in `tools/`):
  1. Non-ANSI headers converted to ANSI. In fsm_full, `clock` renamed to `clk`.
  2. **Bug-planter notes removed**, i.e. comments that exist only in buggy code.
     Example: fsm_full ssscrazy2 line 1 contains “This change is category 1. It
     represents the errors a student might make”.
  3. Spec = neutral sentence + port list. CirFix has no natural-language spec, and
     the VeriFix author has seen the fix, so the spec is not hand-written.
- **Benchmark properties reported, not filtered:**
  - Only 12/16 answer keys fit within ≤5 changed lines, the guard-v2 limit for one
    attempt. The other four (decoder wadden2 9 lines, tff wadden1/2 6 lines each,
    fsm ssscrazy2 16 lines) can only be repaired in stages or with a smaller
    equivalent fix.
  - **Final judge sane in 16/16:** correct code vs itself judged correct 16/16
    (formal 13 EQUIVALENT, 3 UNKNOWN in fsm_full), buggy code 0/16 judged correct
    (13 formal DIFFERENT, 3 caught by fresh stimulus).
  - **Two harness bugs found and fixed before F6** (both outside the frozen list):
    1. `scripts/f1_report.py::RESET_LINE` only recognized the neutral reset name
       `n###` (Tier X). As a result, the final judge’s fresh stimulus in Tier R
       randomized `reset` as data, active ±50% of cycles, so the counter never
       reached overflow. It briefly looked like a “judge blind spot” in
       `first_counter_overflow_wadden_buggy2`. The regex was relaxed to any name;
       940 Tier X testbenches were checked, detected resets did not change.
    2. `rstn` (active-low, tff and lshift_reg) was not in the reset name list, so
       the reset was randomized in the feedback testbench. Added only in the Tier R
       adapter. Five `tb.sv` changed, and the 4-check result stayed 16/21.
  - Modules are short (16–102 lines), so **Tier R does not test length.** It tests
    bug types made by another party.

## Runner changes and regression tests

- `run_f1.py::load_case` gets tiers `X150_heldout`, `X400_heldout`, `OS`, `OX400`,
  `R`. `f1_report.py::judge_row` gets `OS` and `R`. `build_tier_x.py` gets
  `--injected`.
- **Offline replay `k3_dev` (47) and `f4_ladder` (120) identical** after every
  change, with no model call.
  - The only difference is the `expanded`/`repeat` field (F4) that does not exist in
    old records.

## Dropped in F5 (and why)

- **K2 `static`:** not in the frozen loop (user decision).
- **`assign_drop`:** changes the line count (user decision).
- **Tier R sdram_controller:** not supported by the pipeline.
