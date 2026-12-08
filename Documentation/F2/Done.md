# F2 — Agent C v3: Done

> Built the evidence package, graded score, fresh stimulus, and the Yosys final judge. Status: completed 25 November 2026. F2 had no full pre-registration file; the plan below is reconstructed from Blueprint v3 §4.1/§7 F2 and FACTS §7.

> `VERIFIX-FACTS.md` is the only number source. This file records the phase; it does not replace FACTS.

## F2: Agent C v3 (25 November 2026)

Done while DGX was unreachable from the laptop (TCP port 22 timeout, ping failed,
on the same network as the tunnel that worked that morning). No model calls in this
phase.

## What was built

| Part | File | Content |
|---|---|---|
| Final judge, formal | `src/final_judge.py` (`formal_equiv`) | Yosys 0.66: `proc -norom`, `clk2fflogic`, `miter -equiv -ignore_gold_x`, `sat -tempinduct`, registers without `initial` start as X. Output EQUIVALENT / DIFFERENT / UNKNOWN |
| Final judge, fresh stimulus | `src/final_judge.py` (`fresh_stimulus`) | Random differential testbench with seeds 7001–7003, not used during repair |
| Decision | `judge()` | **correct** = pass + fresh stimulus PASS + formal not DIFFERENT |
| Evidence package | `src/evidence.py` | Failing outputs, mismatch count, first time, and a table of ≤8 samples around the first mismatch (inputs, expected, actual). Values are read just before the clock edge. **Not yet used in the F1 prompt** |
| Graded score | `src/agent_c_validator.py` (`graded_score`) | −2 no candidate, −1 compilation failure, otherwise 1 − mismatch/samples. Metric only; rollback still uses `score_result` |

Internal DUT signals (blueprint §4.1 item 2) were not tried.

## Three Yosys problems found and fixed

| Problem | Impact before the fix | Fix |
|---|---|---|
| `-set-init-zero` ignored `initial` values | `initial_value` mutation (Prob104) judged EQUIVALENT | Registers start as X (`-set-init-undef -enable_undef`); X in the reference matches anything |
| Yosys rejected `always_comb` that forms a latch | 82 buggy modules and 7 references became UNKNOWN (ERROR) | `always_comb` → `always @*`, for Yosys only |
| `case` converted to ROM (`$meminit`) with no SAT model | 72 buggy modules and 9 references became UNKNOWN | `proc -norom` |

Without `clk2fflogic`, `posedge_to_negedge` mutations are judged equivalent,
because the SAT model treats all flip-flops as one clock step.

## F2 completion criteria

`python scripts/f2_judge_selfcheck.py` → `results/f2_judge_selfcheck.json`;
`python scripts/f2_evidence_check.py` → `results/f2_evidence_check.json`.

| Requirement | Result | |
|---|---|---|
| Valid evidence package for 737 pairs | **737/737**. No internal reference signal names in the evidence | ✅ |
| Reference vs reference: 0 DIFFERENT (156 problems) | **142 EQUIVALENT, 14 UNKNOWN, 0 DIFFERENT**. Fresh stimulus 156/156 PASS | ✅ |
| Buggy code: none EQUIVALENT (737) | **704 DIFFERENT, 28 UNKNOWN, 5 EQUIVALENT**. All five EQUIVALENT checked one by one (below) | ✅ with caveat |
| Tier X400 (47) | Reference vs reference: 47 UNKNOWN, 0 DIFFERENT. Buggy code: **42 DIFFERENT**, 5 UNKNOWN (4 timeouts 300 s, 1 asynchronous reset ERROR). Max 370 s per check | ✅ |

The five buggy modules judged EQUIVALENT:

| Pair | Cause | Type |
|---|---|---|
| `Prob078`, `Prob097`, `Prob106`, `Prob114` (`sens_drop`) | Incomplete sensitivity list ignored during synthesis, while the simulator follows it | Known formal blind spot |
| `Prob125_kmap3__case_value__L16` | Mutation makes input 5 produce `1'bx`. Yosys treats `x` in the candidate as *don't care*, while the testbench treats X in the DUT as wrong | Formal blind spot |

These are not tool bugs. The judge is still safe, because “correct” also requires
passing the testbench and fresh stimulus. These two blind spots must be listed in
the limitations.

Causes of the 28 UNKNOWN: 19 no example within 24 steps but induction not proven,
6 asynchronous reset ERROR with a non-constant value (Yosys `proc`), 3 timeouts.

## Note for Tier X

EQUIVALENT is practically not reached in 400-line modules: reference vs reference is
always UNKNOWN. So at Tier X the formal layer only detects DIFFERENT. The “correct”
decision there rests on fresh stimulus + not DIFFERENT. The number of UNKNOWN is
always reported.

## Tests

1844 pass (`python -m pytest tests -q`), including
`tests/test_final_judge.py`: 7 problem types (combinational, clock edge,
asynchronous reset, initial value, FSM, latch, case→ROM), equivalent alternative
code, fresh stimulus, evidence table, and graded score.
