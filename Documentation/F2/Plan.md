# F2 — Agent C v3: Plan

> Built the evidence package, graded score, fresh stimulus, and the Yosys final judge. Status: completed 25 November 2026. F2 had no full pre-registration file; the plan below is reconstructed from Blueprint v3 §4.1/§7 F2 and FACTS §7.

> This file preserves the pre-registered plan and records the remaining work. The rules were committed before the run; do not rewrite them after the fact.

> "Frozen" in this plan means the experimental freeze at run time; the file freeze was lifted on 2026-12-07.

## F2 plan (from Blueprint v3 §4.1 and §7 F2)

F2 had no separate pre-registration file. The planned scope was:

1. **Evidence package.** From the VCD, report the failing outputs, mismatch count, first
   divergence time, and a table of at most 8 samples around the first divergence
   (inputs, expected, actual). Read values just before the clock edge.
2. **Internal DUT signals** in the failing-output cone, via a separate dump file so the
   locked testbench is never touched. This item was not built.
3. **Graded score.** No candidate −2, compile failure −1, otherwise
   `1 − mismatch/samples`. Metric only; rollback still uses `score_result`.
4. **Final judge.** Fresh differential stimulus with seeds 7001–7003 (never used during
   repair) and Yosys formal equivalence with `clk2fflogic`, X-init, and
   `sat -tempinduct`. Verdicts: EQUIVALENT / DIFFERENT / UNKNOWN; UNKNOWN is always
   reported.
5. **Done criteria.** Valid `evidence.json` for 737/737 old pairs; reference vs
   reference 0 DIFFERENT; no buggy code EQUIVALENT without manual checking; a test
   that reference internal signal names never enter the evidence.

## What is next

- F2 is closed. Two planned items were not built: internal DUT signals in the evidence package, and using the evidence package in the repair prompt (user decision in F4 kept the full-module prompt).
- If the evidence package is revisited, it belongs to a follow-up experiment, not to the recorded F6 configuration.
- The formal judge blind spots are recorded in `VERIFIX-FACTS.md` §9: incomplete sensitivity lists and explicit `x` can be judged EQUIVALENT. The UNKNOWN count is always reported.
