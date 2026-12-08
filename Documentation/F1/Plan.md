# F1 — Zero Experiment: Plan

> Question: does giving the fixer a location help at 400 lines, and can short problems be solved from the specification alone? Status: completed 25 November 2026. Gate H decided to continue to F3.

> This file preserves the pre-registered plan and records the remaining work. The rules were committed before the run; do not rewrite them after the fact.

> "Frozen" in this plan means the experimental freeze at run time; the file freeze was lifted on 2026-12-07.

## F1: Zero Experiment

Written 25 November 2026, **before the first model call**. Reference: Blueprint v3
§6–§7 (`README.md`).

## Question

In a module of about 400 lines, how much does the repair rate rise when Agent B is
told where the bug is (K4), compared with no location (K1)? And in short modules,
can the problem be solved from the specification alone without seeing the buggy
code (K0)?

## Conditions

| Code | What Agent B receives | Tier |
|---|---|---|
| K0 `regen` | Specification only. After the first reply: its own best module + simulator feedback | S only |
| K1 `no-location` | Spec + numbered listing of the whole module + simulator feedback. Any line may be edited | S, X400 |
| K4 `oracle` | Exactly K1 plus one sentence: “the bug is inside lines a-b”, and only those lines may be edited | S, X400 |

K1 and K4 prompts differ only in that location sentence, so their prompt lengths
are practically equal.

## Changes from Blueprint v3 (recorded before the run)

1. **K0 only at Tier S.** On DGX, rewriting a 400-line module (±4,000 output tokens)
   takes ±25 minutes, far above the 300 s per-call limit (FACTS §6d).
2. **Tier X uses neutral names + mixing** (user decision, 25 Nov). Per-submodule
   prefixes from blueprint §5.2 would make “Output 'u07_out' has N mismatches”
   point directly at the bug block in every condition. Now:
   - all names become `n###`;
   - declarations are collected at the top;
   - statements from different submodules are mixed;
   - inputs are wired to outputs of other submodules with probability 0.5
     (`X-rangkai` becomes the default).
3. **The K4 fragment is the whole item** (one `assign` or one `always` block) that
   contains the bug line, not a group of `case` arms.
4. **No escalation ladder.** One round per condition, so the experiment measures
   only location information.
5. **The edit format (F4) was built before F1**, because the DGX model cannot
   rewrite long modules.
6. **The F1 primary metric is pass (testbench PASS)**, not yet “correct”. The final
   judge (fresh stimulus + Yosys) is built in F2. All candidates are stored, so they
   can be re-judged later.

## Sample

- 20 dev pairs: `eval/f1_pairs.txt`, selected by `scripts/select_f1_pairs.py`.
  Seed 42, stratified by operator, max 1 per problem.
  - Excluded: GATE 2 problems, model-comparison problems, Prob012, and two
    “debug” problems (Prob062, Prob123).
- 28 reserve pairs: `eval/f1_reserve.txt`.
- Tier X400 built for all 48 pairs
  (`python tools/build_tier_x.py --lines 400 --pairs-file eval/f1_x400_build.txt`).
  - **47/48 pass the four checks in §5.2**, including 20/20 main pairs, so no
    replacement was needed.
  - Dropped: `Prob106_always_nolatches__case_value__L13`, because random stimulus
    does not trigger the bug.
  - Length: 346–388 non-empty code lines (port headers included), 25–60 connections,
    spec ±32 KB.
- Fillers come only from the dev split (Prob001–127).

## Machine

- `qwen3.8:latest`, digest `aaee06c39dcf`. The runner stops if the digest changes.
- Shared Ollama on DGX through the tunnel, `FIXER_REASONING_EFFORT=none`, seed 42,
  temperature 0.
- `http` backend without tools. Results in `results/v3/f1/`.

## Counting rules (`src/repair_v3.py`)

- **Budget:** 5 model replies per pair × condition. Cache replies count.
- **Service errors** do not use budget. After 3 in a row, status is
  `LIMIT api_unavailable` and the run may be resumed.
- **300 s timeout** does not use budget. After 3 occurrences, status is
  `LIMIT timeout` and it is reported separately from `FAIL`.
- **Unusable replies** (bad format, edit outside allowed lines, more than 5 lines)
  use budget and enter history.
- A better candidate is accepted. A worse one is rolled back and summarized for
  the model.
- No wall-clock limit per pair.
- Run order: per pair, S then X400, all conditions in sequence, so DGX load is
  spread evenly.

## Metrics

1. **Primary:** PASS per condition × tier, with Wilson 95% intervals.
2. PASS on the first reply; PASS that touches the bug line (K1, K4).
3. Replies rejected by format/guard, `LIMIT`, input/output tokens, seconds.
4. Paired McNemar test for K4 vs K1 per tier (exploratory, N=20).

## Gate H (from the blueprint, unchanged)

| Result | Action |
|---|---|
| X400: K4 − K1 ≥ 15 points | Continue the full plan |
| X400: K4 ≈ K1, both high | Try X800 and/or a weaker model (20 pairs). If still the same: pivot, make RQ3–RQ4 the core, report RQ1 as a negative result |
| X400: K4 ≈ K1, both low | The problem is not location (edit format, spec, or model). Fix B first, repeat F1 |
| S: K0 ≥ K1 | Tier S becomes a sanity check; write it as a finding |

## Known context before the run

`python scripts/x_tier_cone_stats.py`: when tracing signal names backward from a
failing output (information K1 also receives through simulator feedback):
- In **18/20** X400 pairs, the bug fragment directly writes one of the failing
  outputs.
- The median cone is **3 of 68** fragments (±5% of lines).

So simulator feedback already gives a strong location hint at this Tier X. K4 ≈ K1
could mean the model uses that hint itself, and this must be written when reading
Gate H. This bug depth (bug directly in front of the output) is shallower than real
designs.

## How to check

```
python -m pytest tests -q
python tools/build_tier_x.py --lines 400 --pairs-file eval/f1_x400_build.txt   # = f1_pairs + f1_reserve
python scripts/x_tier_cone_stats.py
python scripts/run_f1.py --pairs-file eval/f1_pairs.txt --out results/v3/f1   # needs tunnel + env (see docstring)
```

## Corrections from the smoke test, before the official run (25 Nov evening)

A smoke test on 1 reserve pair
(`Prob082_lfsr32__posedge_to_negedge__L17`, not part of the 20 F1 pairs, in the
removed `f1_smoke` folder; see `Documentation/ARCHIVE.md`) found two tool bugs, not
model bugs:

1. **Guard v2 counted block length, not changed lines.** The model copied the whole
   fragment 17–22 into OLD/NEW but changed only `negedge` → `posedge`. The guard
   counted 6 lines and rejected the correct fix 5 times. It now counts lines that
   actually differ inside the block (`Hunk.size`). The limit stays 5.
2. **A missing `END` on the last line** made the reply look like it had no block.
   A block may now end at the end of the reply or before the next `EDIT`.

After the correction the smoke test was rerun from scratch: K1 and K4 at S and X400
PASS on the first reply; K0 failed 5 times because its own module did not compile
(`q` declared as wire). The K0 answer is identical to the first smoke test (seed
42). No other rule changed.

## F1 Extension: K1 vs K4 on 27 Reserve X400 Pairs

Written 25 November 2026, **after** seeing the F1 results and **before** the
extension run. Approved by the user.

## Why

At F1, X400 gave K4 20/20 vs K1 17/20: a 15-point difference, exactly at the Gate H
threshold, coming from 3 pairs (McNemar p = 0.25). Agent A v3 (F3) needs 3–4 work
days and its value depends on this signal. This extension is **post-result**, so it
must not change the Gate H decision.

## Rules

- **Sample:** all F1 reserve pairs that pass the X400 checks. `eval/f1_ext_pairs.txt`
  = `eval/f1_reserve.txt` without `Prob106_always_nolatches__case_value__L13`
  (dropped at build). 27 pairs, none selected manually.
- **Conditions:** K1 and K4 at X400 only.
- **Same as F1:** model (`qwen3.8:latest`, digest `aaee06c39dcf`), thinking off,
  seed 42, temperature 0, prompt, guard v2 (after smoke-test corrections), 5-reply
  budget, counting rules.
- **Results:** `results/v3/f1_ext/`.
- **Reporting:** the 27 pairs are reported separately, then combined with F1 into 47.
  Metrics: pass, PASS on the first reply, PASS that touches the bug line, exact
  McNemar K4 vs K1, and the final judge.
- **Gate H is not reopened** (still “continue”). This result only sets the next
  order:

| Combined 47 pairs | Next step |
|---|---|
| K4 − K1 ≥ 10 points | F3 (Agent A v3) directly |
| K4 − K1 < 10 points | X800 and/or a variant where the bug does not directly write the output, before F3 |

The 10-point threshold was chosen before the run: half the distance between the
Gate H threshold (15) and zero is still considered “there is room”. It only sets
priority, not a research claim.

## Commands

```
python scripts/run_f1.py --pairs-file eval/f1_ext_pairs.txt --out results/v3/f1_ext --tiers X400 --conditions K1,K4
python scripts/f1_report.py --out results/v3/f1_ext
```

## What is next

- F1 is closed. The 27-pair extension raised the combined X400 result to K4 46 vs K1 41 (10.6 points, McNemar p = 0.125), so Gate H says: continue to F3.
- No further F1 run is planned. X800 and the weaker-model check were cut from the core plan.
- The F1 results feed F3 (localization) and F4 (ladder); see `F3/Done.md` and `F4/Done.md`.
