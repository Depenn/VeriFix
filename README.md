# VeriFix

VeriFix repairs broken Verilog by **locating the bug first**, **editing a small
region**, and **proving the result with a simulator**. The AI is never trusted; the
decision is made by Icarus Verilog plus a separate final judge (fresh stimulus +
Yosys formal equivalence).

## Status

- Blueprint v3 (English) is the `Blueprint v3` section of this README. It replaces
  the standalone blueprint file; the Indonesian original was consolidated here when
  the code freeze was lifted on 2026-12-07.
- Results: `VERIFIX-FACTS.md` is the only number source. F0-F6 are done; F7 is the
  report/demo phase.
- Phase records: `Documentation/F1/` ... `Documentation/F7/`, each with `Done.md`
  (what was done) and `Plan.md` (the plan and what is next).
- Official v3 results: `results/v3/`.
- Older v1 results and documents were removed from the working tree; see
  `Documentation/ARCHIVE.md`.

## Quick start

```bash
python -m pip install -r requirements.txt
python -m pytest tests -q
python tools/tb_guard.py verify
```

A single manual simulation (no model):

```bash
python3 - <<'PY'
import json
d = json.load(open('data/injected/Prob012_xnorgate__logic_invert__L8.json'))
open('/tmp/buggy.sv','w').write(d['buggy'])
open('/tmp/fixed.sv','w').write(d['fixed'])
PY

iverilog -g2012 -o /tmp/sim.vvp \
  Dataset/patched/Prob012_xnorgate_test.sv \
  /tmp/buggy.sv Dataset/patched/Prob012_xnorgate_ref.sv
vvp /tmp/sim.vvp
```

Expected: `Mismatches: 219 in 219 samples`. The fixed file gives 0.

A single v3 repair run (needs a model endpoint and a tunnel opened by the user):

```bash
export FIXER_BACKEND=http
export ZEN_BASE_URL=http://localhost:11435/v1
export FIXER_MODEL=qwen3.8:latest
export FIXER_API_KEY=ollama
export FIXER_REASONING_EFFORT=none
export FIXER_SEED=42

printf '%s\n' Prob012_xnorgate__logic_invert__L8 > /tmp/one.txt
python scripts/run_f1.py --pairs-file /tmp/one.txt --out /tmp/v3_one \
  --tiers S --conditions K1,K4
python scripts/f1_report.py --out /tmp/v3_one
```

Official runs must write under `results/v3/` and use `FIXER_BACKEND=http`.

## Repository map

| Path | Content |
|---|---|
| `src/` | Agents A/B/C, repair loop, edit format, final judge |
| `tools/` | Injectors, Tier X/R builders, testbench generator, hash guard |
| `scripts/` | v3 runner, report scripts, sampling scripts |
| `eval/` | Pair manifests, Agent A evaluation, caches |
| `tests/` | Automated tests (2,879 cases) |
| `data/` | 737 Tier S pairs, 950 Tier O pairs, stitched Tier X manifests, Tier R |
| `Dataset/` | VerilogEval sources, patched testbenches, HDLBits solutions |
| `Documentation/` | F1-F7 phase records (`Done.md`, `Plan.md`), glossary, archive, historical freeze record |
| `results/` | `v3/` official results; historical evidence files |

## Where to read next

- Facts and numbers: `VERIFIX-FACTS.md`
- Blueprint v3 (design, metrics, F0-F7): the `Blueprint v3` section below
- Per-phase record: `Documentation/F<N>/Done.md` and `Documentation/F<N>/Plan.md`
- Tier names (`X400`, `K1`, ...): `Documentation/GLOSSARY.md`
- Historical freeze record and data contracts: `Documentation/FROZEN.md`
- Removed archive and recovery: `Documentation/ARCHIVE.md`
- Report draft: `Documentation/F7/Done.md`
- Folder-level rules for AI assistants: `AGENTS.md`

## Language policy

All active documentation, READMEs, and code comments are English. The former
Indonesian pre-registration originals were consolidated into each phase's `Plan.md`
when the freeze was lifted; the old files remain in git history.

---

# Blueprint v3

> Written 24 November 2026. F0-F6 were executed 25-27 November 2026; F7 is active.
> This is the English text. The section numbers are preserved because FACTS and the
> phase records cite them.
>
> The assumptions below are historical. The timeline changed to two semesters; see
> `Documentation/F7/Plan.md` for the current deadlines.

## 1. One-page summary

**What was wrong with the old plan was not the architecture, but the experiment.**
Three agents (Find → Repair → Check) stay. What changes: what is measured, on what
data, and where Agent A gets its information.

| | Blueprint v2 (old) | Blueprint v3 (this) |
|---|---|---|
| Research question | “Does Agent A help?” on ±20–30-line modules | “At what module length does localization start to matter, and how much?” |
| Main variable | Agent A on/off | Localization mode × **module length** (30 → 150 → 400 → 800 lines) |
| Agent A | Regex that recognizes traces of 12 self-made mutation operators | **Simulation-evidence based**: which output is wrong → trace back to the cause |
| Order | A → B → C | **C → A → B → C** (A needs the failing result from C) |
| Agent B | Rewrite the module, guarded by +3 tokens | Structured edit inside the fragment pointed to by A |
| Agent C | One testbench = feedback and judge | Verification ladder: compile → simulate → fresh stimulus → formal equivalence (judge only) |
| Comparison | Only “without Agent A” | + rewrite from spec, + perfect localization (upper bound) |
| Test bugs | Same 12 operators used to design A | + new operators created after A is frozen, + bugs made by other people |
| Scale | Discarded (“traces of large programs are useless”) | Core: controlled-length benchmark + real modules |

**The most important first step:** before building anything, run the “zero
experiment” (§7, F1). It costs ±150 AI calls and uses code that almost all exists.
The result decides whether the rest of the plan is worth doing or must pivot.

## 2. Diagnosis of the old plan

Seven problems, ordered by how much they damage the conclusions.

**D1. The main experiment hit the ceiling.** Phase 8 vs 9 compared with/without
Agent A on VerilogEval. The model already succeeded almost always: GATE 2 29/30,
Nemotron 10/10. If both are ±95%, a difference cannot be measured with 40 pairs. The
research question was dead before it ran. ARSP shows “bug signal dilution” appears
above ±100 lines and becomes severe above 300 (Claude-3.7: 46.8% → 9.7%).
VerilogEval averages ±29 lines.

**D2. Agent A was circular.** Its rules recognize fingerprints of the bug injector,
not bugs. In code: `IFNEG` was calibrated “62/62 `if_negate` bugs”, `NEG_RHS` catches
`logic_invert`. In numbers: without operator-specific rules, Top-1 9.6% (random
5.8%); `cmp_flip` 0/59. So 48.9% measures “how similar test bugs are to training
bugs”, not localization ability.

**D3. Agent A did not use the most valuable information available.** The testbench
already says which output is wrong and when it first went wrong. Agent A v1 never
read it; it only saw code text. Serious localization tools (CirFix, LocalV) start
from the failing signal and trace it back.

**D4. There was no comparison that could break the claim.** Two are required and
missing: (a) *rewrite from spec without seeing the buggy code* — VerilogEval comes
from HDLBits, whose solutions are on the internet (the model was caught searching for
them, FACTS §6d), so “repaired” could mean “remembered”; (b) *perfect localization* —
give B the real bug line. If (b) is not better than no localization, no localizer can
help, and that is cheap to learn.

**D5. Judge and trainer were the same.** The testbench that gives B feedback also
decides PASS. A “passing but wrong” patch cannot be detected. AutoVeriFix measured
22–31% false passes on incomplete testbenches; we found Prob053 and two neutralization
tricks (Prob144, Prob069).

**D6. The guard was calibrated to the answer key.** “+3 tokens per line” was chosen
because “answer keys add at most +2”. That is only true for one-token mutations. Bugs
whose fix needs a new statement (missing assignment, missing branch) cannot be
repaired.

**D7. Part of the literature base was shaky.**
- “HDL-FixBench (57 bugs, best 40.3%)” was the main justification for §9 and the
  30–50% target. That paper is **not in the paper folder** and was not found on 24
  Nov. What is verified: HWE-Bench (417 tasks from 6 repos, best 70.7%, needs Docker)
  and HWFixBench. Do not cite HDL-FixBench until its PDF is available.
- “Lesson 1: small Verilog-specific models win easily” contradicts its own table:
  GLM-4.7 67–77% above CodeV-R1 50–58%. That table measures spec-to-RTL, not repair.
- The “30–50% success” target was compared with real repository-level bugs. That is
  not comparable to one-token mutations in 20-line modules.

What was **already right** and is kept: simulator as decision maker, hash lock,
dev/heldout split, replay cache, leak audits, and the habit of re-running numbers.
The validity discipline in FACTS is the project’s biggest asset.

## 3. Thesis and research questions

**Thesis.** LLM Verilog repair fails on long modules not because the model cannot
repair, but because it does not know where to look. Localization derived from
simulation evidence restores that ability, and the benefit grows with module length.

| # | Question | Prediction that can be wrong |
|---|---|---|
| RQ1 | How does the repair rate change with module length, with and without localization? | Without localization it falls sharply after ±300 lines; with localization it falls much more slowly. The gap is ≥15 points at the 400-line tier |
| RQ2 | How accurate is evidence-based localization compared with regex rules, especially on unseen bug types? | On old operators, regex may win. On new operators, regex falls close to random; evidence-based does not |
| RQ3 | What percentage of “testbench PASS” is not a correct repair? | >0 and measurable; higher without localization (larger patches) |
| RQ4 | What is the cost per truly repaired bug (calls, tokens, seconds)? | Localization cuts input tokens ≥50% at long tiers (LocalV reports 60–70%) |

Negative results are still results. If RQ1 is wrong (the model stays strong at 800
lines without localization), that is a valid finding and the report shifts to
RQ3–RQ4. Therefore RQ1 is tested first and cheapest (F1).

## 4. v3 architecture

```
                       ┌───────────────────────────────────────────────┐
 buggy module + spec   │ ORCHESTRATOR (budget, escalation ladder, log)  │
 + testbench ─────────►│                                               │
                       │  1. AGENT C  baseline simulation ──► EVIDENCE  │
                       │        (which output is wrong, when, values)   │
                       │  2. AGENT A  evidence + code structure ──► FRAGMENT
                       │        (fragment ranking + reason)             │
                       │  3. AGENT B  local spec + fragment + evidence ──► EDIT
                       │        (search-and-replace inside the fragment)│
                       │  4. AGENT C  verification ladder ──► score     │
                       │        pass → done │ fail → new evidence → 2/3│
                       └───────────────────────────────────────────────┘
        FINAL JUDGE (outside the loop, never feedback):
        fresh random stimulus + formal equivalence against the correct code
```

Three data contracts (JSON, stored per attempt) replace free-form text:
`evidence.json` (C→A,B), `regions.json` (A→B), `edit.json` (B→C).

### 4.1 Agent C — staged validator

Already exists: compile, simulate, verdict `Mismatches: 0 in N`, timeout, VCD.

Additions:
1. **Evidence package.** From the VCD (inputs, `*_ref`, `*_dut`): failing outputs +
   count + first time; a table of at most 8 rows around the first divergence with
   input, expected, actual. Closes FACTS §9 no. 5. AutoChip found that weak models
   cannot connect raw logs to the bug location, so the evidence must be digested.
2. **Internal DUT signals** at divergence, only for signals in the failing-output
   cone. The locked testbench must not be touched: add a separate file with a small
   module that does `initial $dumpvars(0, <DUT path>)`. *Try in Icarus first; skip if
   it does not work.* **Forbidden:** internal signals of the reference module must
   never enter the evidence.
3. **Graded score** (AutoChip): no module −2, compile failure −1, otherwise
   `1 − mismatch/samples`.
4. **Final judge, two layers, evaluation only:**
   - *Fresh stimulus:* differential testbench from the generator (§5.2) with seeds
     never used during repair.
   - *Formal equivalence* (Yosys) candidate vs correct code: `EQUIVALENT` /
     `DIFFERENT` / `UNKNOWN`. The number of `UNKNOWN` is always reported. Note from
     RTLRepairBench (Oct 2026): almost all simulation-vs-formal differences come from
     reset and first-cycle handling, so reset/first-cycle rules are explicit and
     reported.

   Report terms: **pass** = PASS testbench; **correct** = pass + fresh stimulus + not
   `DIFFERENT`. The difference is the false-pass rate (RQ3).

### 4.2 Agent A — evidence-based localizer

Output changes from “10 lines” to **fragment ranking**: one `assign`, one `always`
block, or one `case` arm group, with a line range and a one-sentence reason. Basis:
ARSP found 97.9% of bugs inside one semantic fragment (median 34 lines).

Four score sources, fixed weights tuned **only** on the dev split:

| Layer | Content | Needs |
|---|---|---|
| A1 Cone | Graph “signal ← statement that drives it ← signals it reads (including if/case conditions)”. Backward from each output. Ochiai score: high if the statement is in the failing-output cone and not in passing-output cones | Evidence + graph |
| A2 Distance | Closer to the failing output (graph hops) = higher | Graph |
| A3 Time (optional) | Statements whose target signal changes in the cycles before first divergence | Internal signals (4.1 item 2) |
| A4 Lint | Only real design errors: blocking in clocked block, nonblocking in combinational, incomplete sensitivity, width mismatch, duplicate case label | v1 code |

v1 rules that are mutation fingerprints (`IFNEG`, `NEG_RHS`, `CMP`, all generic
rules) are **removed** from A v3. v1 Agent A stays as the `static` comparison.

Graph construction: choose via a 2-hour test (which covers ≥95% of the 156 reference
modules): (a) Yosys `read_verilog -sv; proc; write_json`, each cell with a `src` line
attribute; (b) own tokenizer on the existing `begin/end` tracker. `pyverilog` is not
recommended because it does not support SystemVerilog.

`hybrid` variant (optional, +1 call): the cone prunes candidates, then the LLM ranks
fragments inside it with the evidence. This is the ARSP two-stage pattern
(partition → repair) without fine-tuning.

**Honest expectation:** on one-output modules the cone covers the whole module, so A1
does not distinguish anything. A v3 Top-1 on old operators at short tiers **may be
lower** than v1’s 48.9%. That is not a regression: v1 wins because it recognizes the
problems. A v3’s claim is on new operators and long tiers.

### 4.3 Agent B — fixer

1. **Output format: search-and-replace edit**, not the whole module. Rewriting 800
   lines is expensive, truncation-prone, and invites unrequested changes. All
   conditions use the same format so only information differs.
2. **Context by “information locality” (LocalV):** the editable fragment (complete),
   module skeleton (ports, declarations, neighbour fragments in the cone), relevant
   spec paragraph, evidence package, summary of rejected attempts. For short tiers,
   the whole module stays as read-only context, as in ARSP.
3. **Guard v2:** edits only inside the allowed fragment (guaranteed by the format, not
   checked afterwards); at most 5 changed lines per attempt; adding statements is
   allowed. Token difference is a metric, not a gate. Neutralization tricks are no
   longer chased with syntax rules; they are caught by the final judge and the
   “patch touches bug line” metric.
4. **Backend:** only `http` without tools. `cli` and `cli_sandbox` are not used for
   any official number.

### 4.4 Orchestrator

Explicit escalation ladder, each step recorded in `pass_stage`:
1. rank-1 fragment → 2. top three → 3. whole cone → 4. whole module.

Best candidate chosen by graded score (already the rollback). Hard limits stay:
calls, seconds, iterations. Cheap → strong model ladder (AutoChip, C2HLSC) is
deferred to Horizon 2 unless quota is loose.

## 5. Benchmark v3

### 5.1 Four tiers

| Tier | Content | Length | Role | Status |
|---|---|---|---|---|
| **S** | 737 existing VerilogEval pairs | ±10–60 lines | continuity with v1, sanity check | exists |
| **X** | Assembled modules: buggy logic from Tier S placed among correct logic from other problems, in one flat module | ±150 / ±400 / ±800 | **main experiment.** Same bug, only context length changes | built (F1) |
| **O** | New mutation operators, created after A v3 is frozen | S and X | generalization to new bug types (RQ2) | built (F5) |
| **R** | Bugs not made by our injector: CirFix (32 scenarios, planted by hardware experts) or RTLLM v2 | tens to thousands of lines | external validity | feasibility test 4 hours (F5) |

Note: `Dataset/_unused/` (picorv32, verilog-axis, etc.) no longer exists in the repo
since 24 Nov, so it is not planned.

### 5.2 Tier X assembly

New tools `tools/stitch.py` + `tools/gen_diff_tb.py`.

1. Take one target pair (buggy + correct) and K reference modules from other problems
   as fillers. K is chosen so the total is close to the target tier.
2. Rename every submodule identifier with a unique prefix (`u07_...`), merge bodies
   into one `BigTop` whose ports are the union. Build `BigRef` the same way from the
   correct versions.
3. Shuffle fragment order with a fixed seed. Concurrent Verilog statements do not
   depend on order, so function does not change.
4. Generate a differential testbench: `BigRef` vs `BigTop`, random seeded stimulus,
   explicit reset order, per-output comparison, output format identical to VerilogEval
   (`Hint: Output ...` and `Mismatches: N in M samples`) so Agent C does not change.
5. Spec = union of each submodule’s `_prompt.txt` with port mapping.
6. Optional `X-rangkai` variant: some filler inputs come from other submodule outputs,
   so cones overlap and one bug propagates to several outputs. Closer to real designs.

Four mandatory checks before a pair enters dataset X:
(i) correct vs correct 0 mismatch on ≥3 seeds; (ii) buggy vs correct fails; (iii) after
replacing the target fragment with the correct version, 0 mismatch; (iv) in the
non-chained variant, only the target output mismatches. Pairs that fail are dropped
and counted.

Weaknesses to write in the report: assembled modules are synthetic; functions do not
interact like real IP; random stimulus only kills easy-to-trigger bugs. Therefore Tier
R and the `X-rangkai` variant exist.

### 5.3 Tier O: new operators

At least six, chosen from the ARSP taxonomy (operator, numeric value, keyword,
variable name, edge) and types that require adding code:

`var_swap` · `const_off_by_one` · `branch_swap` · `assign_drop` · `reset_value` ·
`bit_index_shift` · `state_target_swap`.

Rules: written and run **after** A v3 is frozen (commit hash recorded), by a session
that does not change A. Validation same as old operators (must fail the testbench).

### 5.4 Split

- A/B/C v3 development: **only** Prob001–127 and Tier X targets from those problems.
- Test: Prob128–156 (S and X), all Tier O, all Tier R.
- Admission: the v1 heldout aggregate was already seen (per operator), and this
  blueprint was designed knowing it. Small risk because A v3 has no per-operator
  rules, but it must be written in the limitations. The truly clean tests are Tier O
  and Tier R.
- The heldout split is not random (last 29 problems, more FSM and harder). Report as
  is, do not average with dev.

## 6. Experiment design

### 6.1 Conditions

Model, edit format, budget, and evidence package are the same in all conditions. Only
location information differs.

| Code | Condition | What Agent B receives | Answers |
|---|---|---|---|
| K0 `regen` | Rewrite from spec | Spec only, no buggy code | Is this repair or memorization? (D4) |
| K1 `no-loc` | No localization | Whole module editable | Baseline; equivalent to AutoChip |
| K2 `static` | Agent A v1 | 10 regex lines | Continuity with v1 |
| K3 `evidence` | Agent A v3 | Cone fragments | Main proposal |
| K4 `oracle` | Perfect localization | Fragment containing the bug line | Upper bound of localization benefit |
| K5 `hybrid` | Cone + LLM (optional) | LLM-ranked fragments | Strongest variant |

### 6.2 Metrics (fixed before the run, not changed after)

- **Primary:** percentage **correct** (§4.1) within budget, per condition × tier.
- Pass on first attempt; false pass = pass − correct.
- Localization: fragment/line Top-1/Top-3, MRR, pruning ratio (editable lines ÷ total).
- Patch quality: changed lines, touches bug line or not.
- Cost: calls, input/output tokens (`http` returns usage), seconds.
- Infrastructure failures (429, service timeout, truncated answer) counted separately
  and may be retried; model failures may not.

### 6.3 Statistics

- Paired design: same bug pairs in all conditions. McNemar for each comparison against
  K1, Wilson intervals for each proportion.
- At most 2 pairs per problem; bootstrap with problem as cluster.
- One run per pair as the primary number; 3 repetitions on 15 pairs to measure model
  variation (temperature cannot always be forced to 0).
- Only three planned comparisons: K3 vs K1, K4 vs K1, K3 vs K2. The rest are
  exploratory.

### 6.4 AI call budget

| Package | Content | Runs | ±Calls |
|---|---|---|---|
| Zero experiment (F1) | K0, K1, K4 × {S, X400} × 20 dev pairs | 120 | 150–200 |
| **Core** | K1, K3, K4 × {S, X150, X400} × 40 heldout | 360 | 550–650 |
| Full | + K0, K2 at three tiers; + X800 for K1, K3, K4 | +360 | +550–650 |
| Tier O | K1, K2, K3 × {S, X400} × 30 | 180 | 280–320 |
| Tier R | K1, K3 × feasible scenarios | ≤64 | ≤150 |
| Variation | 15 pairs × 3 repetitions × K1, K3 | 90 | 150 |

With 50 requests/day, the Core package alone needs ±12 days: it does not fit. With
1,000/day (OpenRouter after a minimum top-up), everything finishes in 2–3 days. This
is decision number 1 in §11.

## 7. Work plan

Each phase has completion criteria that can be checked with commands. A phase is not
done because the code exists; it is done when the criteria are met and recorded in
FACTS.

### F0 — Preparation (½ day)
- Archive v1 results: label `results/` as `v1-archive`, do not mix.
- Install Yosys: `pacman -S --needed mingw-w64-ucrt-x86_64-yosys`. Fail within 1 hour →
  try OSS CAD Suite. Still fail → drop formal equivalence, final judge uses fresh
  stimulus only, write it in the limitations.
- Lock backend to `http`; test that fails if official numbers come from `cli`.
- Decide model and quota (§11).

Done when: `yosys -V` works or the cut is recorded; 919 tests still pass.

### F1 — Zero experiment (2–3 days) ← most important
- Build `stitch.py` and `gen_diff_tb.py` (§5.2), enough for X400.
- Add `--oracle-loc` (fill suspect list from `bug_line`; v1 code supports a line list)
  and `--regen` (spec only).
- Run K0, K1, K4 on 20 **dev** pairs at S and X400.

Done when: four checks in §5.2 pass for ≥40 X400 pairs; the 3×2 table is filled.

**Gate H (direction decision):**

| Result | Meaning | Action |
|---|---|---|
| X400: K4 − K1 ≥ 15 points | Localization has room | Continue the full plan |
| X400: K4 ≈ K1, both high | This model is not diluted at 400 lines | Try X800 and/or a weaker model (20 pairs). If still the same: pivot, RQ3–RQ4 become core, report RQ1 as a negative result |
| X400: K4 ≈ K1, both low | The problem is not location (edit format, spec, model) | Fix B first, repeat F1 |
| S: K0 ≥ K1 | Tier S can be solved without seeing buggy code | Tier S becomes a sanity check; write it as a finding |

### F2 — Agent C v3 (2 days)
Evidence package, internal DUT signals (if the trial works), graded score, final judge.

Done when: 737/737 old pairs produce valid `evidence.json`; correct vs correct =
`EQUIVALENT` or `UNKNOWN` for 156 problems (0 `DIFFERENT`); no buggy code is
`EQUIVALENT` (check each `EQUIVALENT` manually: tool bug or finding); a test ensures
reference internal signal names never appear in evidence.

### F3 — Agent A v3 (3–4 days)
Dependency graph → cone → Ochiai → combination → fragments. Tune weights on dev.
Freeze (commit hash in FACTS). Only then run heldout, **once**.

Done when: graph built for ≥95% of modules; per-tier report has fragment Top-k, MRR,
pruning ratio for v1, v3, random; a “v3 without layer X” table exists for each layer.

### F4 — Agent B v3 + Orchestrator (2–3 days, can run parallel to F3)
Edit format, local context, guard v2, escalation ladder.

Done when: 737/737 answer keys can be expressed as edits that pass guard v2;
unparseable or out-of-fragment answers are rejected with a recorded reason; replay from
cache is identical.

### F5 — Benchmark freeze (2 days)
Tier O operators; per-tier pair manifests with seeds, committed **before** the run;
Tier R feasibility test limited to 4 hours (CirFix: at least 10 scenarios whose correct
code passes and buggy code fails in Icarus; otherwise RTLLM v2; otherwise drop Tier R
and write it).

### F6 — Main experiment (3–4 days)
Core package first to completion, then other packages in §6.4 order. Report generated
by scripts from result files, not copied by hand.

### F7 — Report and demo (7 days)
Main figure: correct rate vs module length, one line per condition. That is the
“dilution curve”, and the whole report is built around it.

### Cut order if late (first dropped)
1. A3 layer and `hybrid` → 2. Tier X800 → 3. `X-rangkai` variant → 4. Tier R →
5. K2 `static` at tier X → 6. Formal equivalence (keep fresh stimulus) → 7. Pairs 40
→ 30.

### Must not be cut
F1 and Gate H · K4 `oracle` · K0 `regen` at least at Tier S · at least two length
tiers · Tier O at least 3 operators · fresh-stimulus judge.

## 8. Validity rules

1. Heldout, Tier O, and Tier R are not run before A/B/C are frozen. After they are
   run, any change to A/B/C invalidates the numbers.
2. Pair manifests and seeds are committed before the first run.
3. Answer keys (`fixed`, `bug_line`, `operator`, `description`, `_ref` files) must not
   reach the prompt. Enforced by tests, not intent. The single explicit exception:
   `bug_line` in K4.
4. The final judge never becomes feedback.
5. All model inputs and outputs are stored; model, provider, date recorded.
6. All runs are reported, including failures. No number in the report without a
   command that reproduces it.
7. Every paper quote in the report is checked against the original PDF. Numbers from
   AI summaries (including this document) are not a source.

## 9. Paper → decision map

| Group | Paper | What is taken | Used in |
|---|---|---|---|
| **Core** | ARSP | Bug signal dilution; 97.9% of bugs in one fragment; repair a fragment with global context; scale table as direct comparison | Thesis, A (fragments), B, Tier X |
| | LocalV | Information locality; AST trace from failing signal to driver; line-numbered edit; 60–70% token saving | A1, B (context), RQ4 |
| | AutoChip | Graded score; concise feedback = full history; weak models need digested evidence; model ladder | C, B, K1 |
| | AutoVeriFix | 22–31% false passes without coverage; Python reference model as oracle | RQ3, Horizon 2 |
| | VeriRAG | Logic equivalence as final success condition; Yosys netlist JSON | Final judge, A graph |
| **Supporting** | LLM4SecHW | Mine bug-fix pairs from commit history | Horizon 2 (real bugs) |
| | VFlow, REvolution | “Many candidates → test → targeted repair”; failed and successful candidates treated differently | Orchestrator (ranking only) |
| | VeriOpt | Role separation with checklists | Not adopted: adds calls without evidence |
| | HiVeGen, RTLRepoCoder | Hierarchy and cross-file context | Horizon 2 (multi-module) |
| | HLS-Eval | Tiered metrics; separate worker pools for LLM and simulation | C ladder, experiment scripts |
| | C2HLSC | Bottom-up decomposition; switch to a strong model after repeated failure | Horizon 2 |
| **Out of scope** | EARL, VeriReason, VeriPrefer, ChipSeek-R1, DeepRTL, QiMeng, SAGE-HLS | All train models. Two useful notes: decisive tokens are in `always/if/case/assign` (EARL) → mutation targets; model confidence does not correlate with functional correctness (VeriPrefer) → never use “the model is confident” as a verdict | Tier O, C principle |

Missing from the folder and needed before the report: CirFix (ASPLOS 2022), RTL-Repair
(ASPLOS 2024), HWE-Bench (arXiv 2604.14709), “What Do RTL Repair Benchmarks Actually
Measure?” (arXiv 2610.28595), and the comparisons named by ARSP: Strider, MEIC,
VeriDebug.

## 10. Risks

| Risk | Sign | Mitigation |
|---|---|---|
| Main hypothesis is wrong | Gate H: K4 ≈ K1 | Planned: pivot to RQ3–RQ4, report the negative result |
| Quota is not enough | <200 calls/day | §11 decision 1; if still 50/day: Core only, 30 pairs, 2 tiers |
| Free model disappears or changes | Results vary by day | Full cache; one model per package; record dates |
| Answers truncated on long modules | `finish_reason=length` | Edit format (short output); count as infrastructure failure |
| Yosys cannot read some problems | Many `UNKNOWN` | Report oracle coverage; fresh stimulus still runs |
| Tier X assembler produces invalid modules | §5.2 checks fail | Drop and count pairs; do not patch manually |
| Random stimulus does not trigger sequential bugs | Tier X dominated by combinational | Report composition; limit the share per problem type when selecting pairs |
| A v3 loses to v1 at short tiers | Top-1 < 48.9% | Expected (§4.2); not a reason to put fingerprint rules back |
| Time runs out | F3 not frozen by 7 Dec | Cut order §7 |
| CirFix does not run in Icarus | 4-hour test fails | RTLLM v2, then drop |

## 11. Decisions the user must make

1. **Quota.** Top up OpenRouter once so the free-model limit rises to 1,000/day, or
   stay at 50/day with a much smaller plan. Recommendation: top up. Check current
   rules; the 50/1,000 numbers are from October.
2. **Main model.** Recommendation: one strong, stable model as primary (candidate from
   the 10 Nov test: `nemotron-3-ultra`, 10/10 on dev), one weaker model as secondary if
   Gate H shows a ceiling. Do not wait for DGX.
3. **Deadline.** Confirm 20 Dec to the supervisor. If looser, add Tier R and the
   `hybrid` variant first.
4. **To the supervisor:** communicate the research-question change (from “does A
   help?” to “dilution curve”) before F1 finishes, not after.

## 12. Horizon 2 (if the project continues after December)

- **Without correct code as reference:** oracle from a Python reference model generated
  from the spec, with coverage feedback (AutoVeriFix).
- **Multi-module and multi-file:** cross-module dependency graph, cross-file context
  (RTLRepoCoder, HiVeGen). HWE-Bench names three failure sources at repository scale:
  localization, hardware semantic reasoning, cross-file coordination.
- **Real bugs:** mine repair commits (LLM4SecHW); Verilator subset of HWE-Bench (172
  tasks, needs Docker/Linux, suitable for DGX).
- **Repair memory:** library of verified bug-fix pairs searched by structural
  similarity (VeriRAG).
- **Fine-tuning data:** each attempt already produces simulator-labeled “better/worse
  patch” pairs. That is DPO material (VeriPrefer), free as a side effect.

## Sources checked outside the folder (24 Nov 2026)

- CirFix: 32 scenarios from 11 projects, planted by three hardware experts; 21/32
  plausible, 16/32 correct; original evaluation uses VCS. Repo:
  `github.com/hammad-a/verilog_repair`.
- RTL-Repair: 16 correct repairs, median 0.70 s; lists CirFix with 10 correct (different
  setting from the CirFix paper). Repo: `github.com/ekiwi/rtl-repair`.
- HWE-Bench (arXiv 2604.14709): 417 tasks, 6 repos, best 70.7%; Verilator/VCS, Docker.
- “What Do RTL Repair Benchmarks Actually Measure?” (arXiv 2610.28595): separate
  syntax bugs from behavioral bugs, report reset/first-cycle semantics, include a
  spec-only comparison, report oracle coverage.
- HDL-FixBench: **not found.**

All numbers in this section come from search results and automatic summaries. Check
the PDFs before quoting.
