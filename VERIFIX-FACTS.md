# VeriFix — Project Facts (Source of Truth)

> **This document is the main reference.** If another document contradicts it,
> this file is correct.
> Last updated: **7 December 2026** (English translation of the human-readable
> comments, docstrings, and messages under `src/`, `tests/`, `tools/`, and
> `scripts/`. The code freeze was **lifted**; `Documentation/FROZEN.md` is now a
> historical record. Documentation was consolidated so each `Documentation/F1`–`F7`
> has `Done.md` (what was done) and `Plan.md` (the plan and what is next), and
> Blueprint v3 was merged into `README.md`. Machine-readable status values and
> hashed answer-key strings were kept unchanged. Verification verdicts are now
> `EQUIVALENT` / `DIFFERENT` / `UNKNOWN`; old result files still use
> `SETARA` / `BEDA` / `TAK-TAHU` and are normalized on read. F3/F6 numbers in §5/§7
> were measured on the pre-translation code; they remain historical results, not a
> description of the current checkout. Earlier update: 1 December 2026, repository
> cleanup — v1 archive and DGX notes removed, active documentation translated to
> English, numbers unchanged, F6 Tier O robustness check added; official F6
> numbers are from 27 Nov).
> The last full number verification for the v1 pipeline was 7 November 2026
> (tool-access audit and `cli_sandbox`, §6d; GATE 2 §6c; earlier 5 Nov §6b, 2 Nov
> §6). v3 numbers in §5 and §7 were last verified 27 Nov. Every number here was
> re-run, not copied from an old report.
>
> **Active plan (since 25 Nov 2026):** the `Blueprint v3` section of `README.md`.
> The blueprint is a plan, not a number source; paper numbers in it came from AI
> summaries and must be checked against the PDFs.
>
> Historical documents that no longer define scope: `VeriFix-Project-Details(old).md`
> (v2 blueprint), `NotebookLMRangkumPaper.md` (its “relevance” section still
> discusses Llama/LoRA/Docker). Removed paths and recovery commits are listed in
> `Documentation/ARCHIVE.md`.
>
> **v1 / v3 labels in this file:** sections that only apply to the v1 pipeline
> (Oct–Nov) are marked **v1 (archive)**. They are history, not the v3 plan or
> results.

---

## 1. VeriFix in one sentence

VeriFix is a program that takes a broken Verilog module, **points to the line that
is likely wrong** (Agent A), **asks an AI to repair only that line** (Agent B),
and **proves the repair with testbench simulation** (Agent C). Steps B and C are
repeated until the testbench passes or the budget runs out.

## 2. VeriFix in one paragraph

LLMs can write new Verilog reasonably well, but they often fail when asked to
*repair* existing code. Patches are too large, break other parts, or look correct
while being functionally wrong. The ARSP paper (checked against the PDF on 27 Nov)
found 142 of 145 bugs (97.9%) inside a single semantic fragment, so **small,
targeted repairs** make sense. VeriFix tests that idea: **locate first, repair a
little, then verify with a simulator.** The AI is never trusted. The decision is
made by the simulator (Icarus Verilog) and a testbench locked by hash, so the AI
cannot cheat.

---

## 3. Scope: then vs now

The original proposal was too large for 11 weeks, so it was cut on 5 Oct 2026.

> **v1 (archive) for the third column.** That column is the v1 decision (5 Oct).
> What changed in v3 is in the “v3 changes” paragraph below the table, the model
> in §7 F0, and the two-semester timeline in §7.

| Aspect | Original proposal (NOT APPLICABLE) | **v1 (Oct–Nov)** | Reason |
|---|---|---|---|
| AI model | Llama 3.1 8B + LoRA fine-tune | **Free `opencode/big-pickle`** via `opencode run` | Fine-tuning needs 1–2 months + GPU. HWFixBench: a Verilog fine-tune can be worse than the base model |
| Simulator | Verilator | **Icarus Verilog 13.0** (MSYS2) | Already installed; enough for small modules |
| Environment | Docker | **Native Windows** | No Docker/WSL needed |
| Benchmark | HDL-FixBench (OpenTitan, CVA6; **paper not found, do not cite**) | **VerilogEval v2** (156 problems) + self-made bugs | HDL-FixBench needs Docker; Icarus cannot compile a project that large |
| Agent A | Rule-based + LLM | **Rule-based only (regex), no AI** | Free, fast, deterministic |
| Duration | 9 months | **11 weeks** (started 5 Oct 2026) | Actual remaining time |

**What did not change:** 3 agents (Find → Repair → Check), the repair loop, and
the principle “AI repairs existing code, not write from scratch”.

**v3 changes (adopted 25 Nov; F0–F6 done by 27 Nov, §7):** the research question
became the “dilution curve” (localization mode × module length). Agent A is
evidence-based (the v1 regex rules remain as the `static` comparison), Agent B
writes search-and-replace edits, the final judge is separate (fresh stimulus +
formal equivalence), the only official backend is `http`, and the benchmark has
tiers S/X/O/R. Details: Blueprint v3 §1 and §4–§6. The table above and §4 still
describe the v1 code.

---

## 4. How the pipeline works

> **v1 (archive).** This section describes the v1 pipeline: regex Agent A, rounds +
> escalation, line guard, 900 s / 15 calls. Some files are still used by v3 and
> are frozen (list in §7 F4). The v3 flow (conditions K0–K4, ladder, EDIT blocks,
> final judge): Blueprint v3 §4 and §7 F1–F4 below.

```
 Dataset of bugs  ──►  ORCHESTRATOR  (src/orchestrator.py)
 (data/injected)        │  testbench hash check BEFORE & AFTER (anti-cheat)
                        ▼
                 ┌─ Agent A  Localizer ─► "line 8 is the most suspicious"
                 │
   max 5x/round  ├─ Agent B  Fixer (AI) ─► new code, ONLY the suspect line may change
                 │
                 └─ Agent C  Validator ─► PASS / FAIL + mismatch count + short hint
                        │
                        ├─ PASS  → done
                        ├─ FAIL but better → keep as best candidate
                        └─ FAIL worse     → ROLLBACK to best candidate
```

| Component | Input | Output | File |
|---|---|---|---|
| **Bug injector** | Correct answer `_ref.sv` | Broken version + bug line (answer key) | `src/inject.py`, `tools/build_dataset.py` |
| **Agent A — Localizer** | Broken code | Up to 10 suspect lines, highest score first | `src/agent_a_localizer.py` |
| **Agent B — Fixer** | Broken code + suspect lines + specification + C feedback | Repaired code (rejected if it changes lines outside the list) | `src/agent_b_fixer.py` |
| **Agent C — Validator** | Candidate code + testbench | PASS/FAIL, mismatch count, first mismatch time | `src/agent_c_validator.py` |
| **Orchestrator** | One bug pair | Final status: `PASS` / `FAIL` / `LIMIT` / `TAMPERED` | `src/orchestrator.py` |
| **Testbench lock** | 156 testbenches | SHA-256; changed → `TAMPERED` | `tools/tb_guard.py` |

Hard limits per pair: **5 iterations per round (max 2 rounds), 900 s total, 15 AI
calls total.** One AI call max 300 s.

**Escalation (since 6 Nov):** if all round 1 attempts (Agent A top-10) fail, round
2 uses **all code lines** as suspects. Agent A rules do not change. The round in
which PASS was reached is stored in `pass_round`; **only `pass_round = 1` is purely
the result of Agent A top-10.**

### A real example (Prob012, XNOR gate)

| Stage | Content |
|---|---|
| Correct code | `assign out = ~(a^b);` |
| Injected bug (`logic_invert`, line 8) | `assign out = ~(~(a^b));` → XOR, not XNOR |
| Agent C baseline | FAIL, **219 mismatches out of 219 samples** |
| Agent A | Line 8 ranked 1 (`NEG_RHS` rule in v1) |
| Agent B (AI) | Returns `assign out = ~(a^b);`, only line 8 changed |
| Agent C | **PASS**, 0 mismatches |

Reproduction without AI (replay cache): copy `results/verify_2026-11-05_guard`
(the v1 archive is removed from the working tree; recover it from the commit in
`Documentation/ARCHIVE.md`) to a temporary folder, then
`python scripts/run_pipeline.py --out <folder> --work <folder>/orch --pair Prob012_xnorgate__logic_invert__L8`
→ PASS, 0 AI calls. Copy first because the run overwrites `orch_*.json` and
`batch_summary.csv` in `--out`.

---

## 5. Verified numbers (last verified 27 Nov 2026, F6; v1 numbers last 6 Nov)

> **Mix of v1 and v3.** The “Agent A” row (official, dev, all 737, random, no
> rules, weakest operator) is Agent A **v1** (regex). “Pipeline”, “Leak effect”,
> “GATE 2”, “Patch quality”, “Stress run”, “phase 8” are **v1 (archive)** results,
> not accuracy. The “F6” rows at the bottom are **v3** results. Agent A v3 numbers:
> §7 F3. The dataset, automated tests, and anti-cheat keys apply to both.
>
> **Historical v1 result paths** in this table were removed from the working tree
> on 1 Dec 2026. Their files remain in git history; see `Documentation/ARCHIVE.md`.
> The numbers in this table are unchanged.

| Item | Value | How to check |
|---|---|---|
| VerilogEval problems in the original dataset | 156 | `Dataset/patched/*_test.sv` |
| Bug pairs in `data/injected/` | **737 pairs, 156/156 problems** (rebuilt 2 Nov) | `ls data/injected \| wc -l` |
| Mutation operators that produced bugs | 11 of 12 (`blocking_to_nonblocking` = 0) | group `ls data/injected` by operator |
| **Agent A — official number** (heldout Prob128–156, N=272) | **Top-1 48.9% / Top-3 71.7% / MRR 0.620** | `python eval/localizer_eval.py` (“per split”) |
| Agent A on dev split (Prob001–127, used to design rules) | 68.8% / 91.2% / 0.807 — **do not quote as accuracy** | same |
| Agent A on all 737 (dev + heldout mixed) | 61.5% / 84.0% / 0.738 | same |
| Random guess (heldout) | Top-1 5.8% / Top-3 16.6% | same |
| Agent A without operator-specific rules (heldout) | Top-1 9.6% / Top-3 29.8% | same |
| Agent A weakest operators (heldout) | `cmp_flip` 0/59, `op_swap` 0/25 at Top-1 | same |
| Agent C — false PASS with old / new rule | 221/737 (30%) → **0/737** | `python scripts/audit_validator.py` (v1 archive; CSV removed) |
| Automated tests | **2917 pass** (26 Nov evening, + Tier O 950 answer keys, OX400, Tier R). **Current checkout, 7 Dec 2026: 2869 pass, 10 skipped, 0 failures** (the archive check `test_used_pairs_cover_every_heldout_pair_in_earlier_run_records` is skipped when the archived `results/verify_*` folders are absent; the freeze test was removed when the freeze was lifted). Earlier 1870 (26 Nov, + K3v2 ladder and offline replay). Earlier 1847 (25 Nov evening, including final judge and F2 evidence package, phase-8 tools, `http` path with mock server, `cli_sandbox`, `results/v3/` guard, v3 edit format for 737 + 47 answer keys, v3 prompt leak checks, v3 loop) | `python -m pytest tests -q` |
| Anti-cheat keys | 312 files: 156 testbenches + 156 references (5 Nov) | `python tools/tb_guard.py verify` |
| End-to-end pipeline (original spec + new Agent C) | **13/13 PASS** (3 Week 6 pairs + 10 random seed 42) — **small sample** | `results/e2e_specfix/` (v1 archive) |
| Specification leak effect (10 pairs) | leaked 10/10 vs original 10/10 — no difference in this sample | `python scripts/leak_ablation.py` |
| Pipeline after 5 Nov audit + tightened guard | **6/6 PASS** on iteration 1, all patches 1 line (3 Week 6 pairs + 3 heldout that are hard for Agent A) — **small, selected sample, not a success rate** | `results/verify_2026-11-05_guard/` (v1 archive) |
| **GATE 2 (dev split, 30 pairs, 30 problems)** | **PASS, G1–G5.** 29/30 PASS (95% CI: 83.3–99.4%), 28 on iteration 1, 36 AI calls, median 22.6 s/pair. **Optimistic; do not quote as VeriFix accuracy. Could not be proven free of answer-key leakage (§6d)** | `python eval/gate2_report.py --out results/gate2 --manifest eval/gate2_pairs.txt --replay results/gate2_replay2` (v1 archive) |
| GATE 2 patch quality | 29/29 touched the bug line, 28/29 one line, 24/29 exactly equal to the answer key (5 checked manually: equivalent) | same |
| Stress run (4 dev pairs, bug line outside the suspect list, special 2 iterations/round) | **0/4 PASS in round 1, 4/4 in round 2**, 4/4 touched the bug line. Tests the escalation path, **not a success rate** | `results/gate2_stress_v2/` (v1 archive) |
| Heldout pairs ever run by AI before phase 8 | **6 pairs** (3 in `results/verify_*`, 3 in `results/leak_ablation/`). `results/e2e_specfix/` contains only dev problems | `tests/test_phase8.py` |
| Phase 8 and 9 sample (phase 8 run was partial, see §7) | 40 heldout pairs, 29 problems, max 2 per problem, seed 42. Agent A top-10 on the sample 97.5% vs 89.8% in the pool (only 1/40 outside top-10) | `python scripts/select_phase8_pairs.py`, `eval/phase8_pairs.txt` |
| **F6 Core (v3, 40 heldout pairs, 22 problems) — % correct** | S: K0 62.5 / K1 90.0 / K3 90.0 / K4 97.5. X150: K1 70.0 / K3 75.0 / K4 90.0. X400: K1 67.5 / K3 70.0 / K4 80.0. 0 LIMIT (27 Nov) | replay offline first (`results/v3/README.md`), then `python scripts/f6_report.py --out results/v3/f6_inti` |
| **F6 primary test (exact McNemar, correct)** | K3 vs K1: S 2:2 p 1.0; X150 3:1 p 0.625; X400 3:2 p 1.0. K4 vs K1: S 3:0 p 0.25; X150 9:1 **p 0.0215**; X400 7:2 p 0.18. 6 tests without correction; Bonferroni (0.008) not passed | same |
| F6 Core module length (raw lines, 40 pairs) | S median 38 (17–78), X150 171 (152–187), X400 443 (418–462). Note: “253 lines” in F3 means statement lines inside fragments, not raw lines (X400 heldout raw median 442) | `python scripts/f7_tables.py` → `Documentation/F7/tables/t1_module_lengths.md` |
| F6 Agent A in the run (top-1 fragment contains the bug) | Core 24/40; Tier O 12/30; Tier R 14/16 | same + `--out results/v3/f6_o`, `results/v3/f6_r` |
| F6 Tier O / Tier R (exploratory) — correct | OS K1 20 / K3 19; OX400 K1 12 / K3 13 (of 30). R K1 8 / K3 8 (of 16, identical pairs) | replay offline first, then `python scripts/f6_report.py --out results/v3/f6_o` / `f6_r` |
| F6 judge robustness, Tier O (1 Dec, partial) | OS K1 20 / K3 19; OX400 K1 12 / K3 13. Formal without wall-clock limit: 34 EQUIVALENT, 30 UNKNOWN, 1 DIFFERENT (old result file uses `SETARA`/`TAK-TAHU`/`BEDA`). Core and Tier R pending | `results/v3/f6_o/f6_robust.md`, `judge_robust.json` |

> **Why the numbers differ from the old Week 1–6 reports?**
> (Those reports were removed from the repo on 27 Nov because they were derived
> from Week 1–6 Pelaksanaan. Their last content is in git history.)
> - The report mentioned Top-1 33.3%. That was an early result (N=30) **before**
>   the Agent A rules were fixed. The official number is now 48.9% (heldout, N=272).
> - The report mentioned 737 pairs, and that number is correct again. It was
>   briefly 460 pairs (Prob001–Prob127) because Prob128–Prob156 were not committed
>   on 12 Oct; they were rebuilt with `python tools/build_dataset.py --clean`.
> - **Do not quote dev or “all 737” numbers** (68.9% / 89.8%, 68.8% / 91.2%,
>   61.5% / 82.9%, 61.5% / 84.0%). Those include the problems used to design Agent
>   A’s rules. Quote: **48.9% / 71.7% / 0.620**.
> - Dev/all Top-3 rose slightly on 5 Nov because one line no longer took several
>   top-10 slots (§6b). Heldout numbers **did not change**.

---

## 6. Validity audit (2 Nov 2026): three problems, all fixed

Full details and evidence: the v1 audit document was removed; see
`Documentation/ARCHIVE.md` for the recovery commit.

| # | Problem | Fix | Guard |
|---|---|---|---|
| 1 | Agent B received a **bug description** (“if condition inverted”) as its specification = answer key | `src/spec.py` → original spec `Dataset/Verilog-eval/<problem>_prompt.txt`, no fallback | `tests/test_spec_no_leak.py` (741 tests) |
| 2 | Agent A rules were tuned **and** tested on the same problems (Prob001–127) | dev/heldout split, random baseline, variant without operator-specific rules; rules frozen | `eval/localizer_eval.py` |
| 3 | Agent C gave **false PASS** on multi-output modules (read “no mismatches” for one output), and defaulted to PASS when no summary existed | PASS only if `Mismatches: 0 in N samples` | `tests/test_validator_verdict.py` |

What must still be admitted:
- Agent A was tested on **new problems**, but the **bug types** are still the same
  12 operators. Without operator-specific rules, Agent A is close to random, so
  Agent A is a *detector of known bug patterns*.
- Old documents said Agent A used the `pyverilog` AST. The code actually uses
  **regex + `begin/end` block tracking**, no pyverilog.

## 6b. Pre-GATE 2 audit (5 Nov 2026)

Details: the v1 audit document was removed; see `Documentation/ARCHIVE.md`.

| # | Problem | Fix |
|---|---|---|
| 1 | **The repair loop was useless**: after rollback, the next prompt was identical, so replay cache repeated the failed answer (1 AI call across 3 iterations) | Rejected attempts are summarized and sent back to Agent B (`history`) |
| 2 | `scripts/compare_backends.py` still sent the bug description as spec | `load_spec`, plus a static test for all scripts |
| 3 | Agent C: simulation timeout crashed the batch; stale run artefacts were read; feedback was minimal | Timeout becomes `FAIL`; stale artefacts removed; feedback includes per-output hints + compile errors |
| 4 | Orchestrator: `ref_path=None` became `"None"`, PASS without final hash check, suspect lines not recorded | Fixed |
| 5 | `tb_guard` did not lock `_ref.sv` | Locks 156 testbenches + 156 references |
| 6 | Agent A top-10 contained duplicate lines (514/737 pairs) | One entry per line; rules/scores unchanged; heldout stays 48.9/71.7/0.620 |
| 7 | 13 `write_agent_a*.py` scripts could overwrite the frozen Agent A | Removed, plus 12 scratch scripts; unit tests moved to `tests/` |
| 8 | Line guard could be bypassed (Prob144: AI stuffed a correct statement into the suspect line to neutralize a bug outside the list) | Guard tightened: reject inserted/deleted code lines and lines with extra statements/keywords. 737/737 answer keys still pass |

## 6c. GATE 2 (6 Nov 2026)

Details: the v1 Week 7 record was removed; see `Documentation/ARCHIVE.md`.

| # | Problem found | Fix |
|---|---|---|
| 1 | 300 s timeout was not hard: recorded up to 524.8 s because `node` under `cmd /c` stayed alive; batch could hang | Kill the whole process tree (`run_with_hard_timeout`) |
| 2 | Retries inside `fix()` were not counted, so the 15-call limit was not hard | Count `attempts`; cap retries by remaining quota |
| 3 | **Line guard bypassed again** (Prob069): ternary `1'b1 ? ... :` made the bug line dead code; simulator still passed | One line max **+3 tokens**. Answer keys max +2; tricks +5/+13/+176. 737/737 still pass |
| 4 | 3 consecutive timeouts were treated as a dead service, so the batch stopped although the service was alive | Only non-timeout failures count as a dead service |

## 6d. Agent B tool-access audit (6 Nov 2026): not fixed on the v1 path (v3 uses `http` only, §7 F0)

Source: `~/.local/share/opencode/opencode.db` (`session_v2`,
`session_message`) and `log/opencode.log`, read-only. Only 18 Agent B sessions
from 6 Nov remain (the ones that timed out). The other 85 sessions were deleted
automatically, so they cannot be fully audited.

| Finding | Evidence |
|---|---|
| Agent `plan` gave the model tools `shell`, `read`, `grep`, `glob`, `webfetch`, `websearch` | 18 sessions: 59 shell, 31 read, 19 grep, 17 webfetch, 7 glob, 3 websearch |
| **The model read answer keys** | `Dataset/**/*_ref.sv` and `data/injected/*.json`, including heldout Prob141, plus `results/` and `src/` |
| **The model searched for solutions online** | HDLBits solutions on GitHub and blogs (K-map `mux_in` and reservoir problems) |
| Deleted sessions also used tools | 8 `bash`/`rg` processes in the log did not match surviving sessions, e.g. `rg gshare` in `Dataset` (07:14 UTC). `read` and `webfetch` are not in the log, so accepted answers cannot be proven clean |
| Sessions ran the repo, not a scratch folder | `PWD` containing the repo path overrode `cwd=scratch` (tested: without `PWD` → scratch; `PWD`=repo → repo). The 5 Nov run used scratch; 2 Nov and 6 Nov used the repo |
| 300 s timeout killed only the client | The session kept running in the background `opencode serve --service` for up to 3,595 s and overlapped retries |
| Quota ran out much faster than expected | 100 `opencode run` calls before the first error on 6 Nov (not 39). 18 timeout sessions used 128 steps; 82 other sessions at least 1 step, so at least ±210 steps. `title` calls are not counted |
| Free limit applies across models | 6 Nov ±13:22 UTC: `glm-5.3-flash-free` and `deepseek-v4.1-flash-free` also returned `provider.quota` |

What is safe: no command wrote to the repo or touched credentials in those 18
sessions, and `python tools/tb_guard.py verify` still matches.

**Impact:** GATE 2 and 34 phase-8 results cannot be proven free of leakage. Do
not quote them as official results, and do not continue phase 8 with `--resume`
on that path. The model decision and rerun waited for user approval.

> **Model and machine history, 7–25 Nov (archive).** The paragraphs below were
> written per date; some statuses are already superseded. Current status: model
> in §7 F0, results in §5 and §7. The DGX setup notes were removed; historical
> DGX numbers are kept below because they affected the model choice.

**User decision 7 Nov: keep `opencode/big-pickle`.** Its free endpoint only
accepts calls from inside OpenCode, so the new path stayed `opencode run`, the
**`cli_sandbox`** backend (since 7 Nov, `tests/test_cli_sandbox.py`).

| Part | Content |
|---|---|
| How it works | Each call uses a new empty folder outside the repo, `opencode.json` with denied permissions, `PWD` removed, and `--standalone` so timeout kills the session |
| Closed | `shell`, `bash`, `execute`, `webfetch`, `websearch`, `codesearch`, `task`, `skill`, `question`, `external_directory`, `edit`, `write`, `worktree`, `session`, `lsp`. **`execute` (JS with `fetch`) was not in the audit above**; found on 7 Nov |
| Still available | `read`, `grep`, `glob`, only for that empty folder |
| Real-model test (7 Nov) | Asked to read a decoy file via absolute path and `..`, read repo `AGENTS.md`, and access the internet: all failed; decoy and `AGENTS.md` content did not appear. Prob012 (dev): PASS, 1 call, 0 tools (`results/sandbox_smoke/`) |
| Extra guard | A tool outside `read`/`grep`/`glob` that completes makes the answer rejected (`sandbox violation`). Tool use is logged in `<out>/sandbox_tools.jsonl` and `fix_*.json`. Sessions are not deleted |
| Limitation | Closing all tools, or also `read`/`grep`/`glob`, makes the service return 429 `FreeUsageLimitError` even with quota available (5 times, while an unrestricted control succeeded 5 times in the same minute). Cause unknown; terms can change. Tool list is per name; recheck when opencode version (now v2.0.27) changes |

**Next user decision, 7 Nov:** work paused while waiting for DGX Spark permission.
`cli_sandbox` remains a backup. If moving to DGX, the model is selected on the dev
split, GATE 2 and phase 8 are rerun from scratch in a new folder, and
`big-pickle` results are not merged.

Status at the time: no new numbers. GATE 2 rerun (`results/gate2_sandbox/`) paused
at 21/30 pairs since 10:57, 7 Nov: the free quota was genuinely exhausted, because
unrestricted calls were also rejected at 11:26. That day used about 40 calls, so
the limit is not fixed (6 Nov: 100 `opencode run`). Phase 8 was not rerun on this
path. To replay old records, set `FIXER_BACKEND=cli`, because the `cli_sandbox`
cache key differs.

**`http` path (prepared 6 Nov, `tests/test_http_backend.py`):** no tools, 300 s
total limit, SDK retries off, empty reply counted as a service error, model
identity recorded in `fix_*.json`. Prompt, guard, limits, Agent A, and `cli` cache
key unchanged. **Tested only with a mock server, not a real model**, so no new
numbers. Settings via env: `FIXER_BACKEND=http`, `ZEN_BASE_URL`, `FIXER_MODEL`,
`FIXER_API_KEY`, `FIXER_SEED`, `FIXER_PROVIDER` (OpenRouter only), and since 25 Nov
`FIXER_REASONING_EFFORT` (e.g. `none` to disable thinking; only sent and included
in the cache key when set). Candidate machines: DGX Spark 128 GB, OpenRouter
backup.

**DGX access (9 Nov):** account `s111310521` active, SSH key, docker group. Disk
quota **soft 15 GB, hard 20 GB**. Candidate GGUF Q4 weights: Qwen3.8-27B
±16.5–17.8 GB, Qwen3-Coder-Next ±48 GB, GPT-OSS-120B ±63 GB (Hugging Face and
third-party sites, not measured on the machine). So 3 models do not fit in this
quota. User could log in and open an `ssh -L` tunnel on port 11000 (reported by
user, 9 Nov). Machine check (9 Nov, user output): a shared Ollama container on
port 11434 had `qwen3.8:latest` (27B Q4, 17.7 GB), `qwen3.6:35b-a3b` (35B Q4,
22.6 GB), and `gemma4:26b-a4b-it-qat` (15.6 GB), so these weights are not in the
personal quota. Qwen3-Coder-Next and GPT-OSS-120B were not there. Port 11000 on
DGX was another application, not a model API, so the tunnel had to go to 11434.
`qwen3.8:latest` test (9 Nov): `size_vram=0` (CPU), context 262144, about 0.5
token/s. XNOR problem with thinking did not finish in 150 s (300 s timeout
without streaming); without thinking (`reasoning_effort: none`) it finished in
73 s. Not usable for a run, so no pipeline/accuracy numbers from DGX at that time.
Visible cause: new container with `--gpus=all` failed CUDA (`No CUDA GPUs are
available`) although `nvidia-smi -L` still showed the GPU and `nvidia-smi` showed
`ERR!`. Root cause unknown; likely needed an admin.

**Free OpenRouter model test (10 Nov):** the `http` path worked with a real model.
On 10 dev pairs not used by GATE 2, `nvidia/nemotron-3-ultra-550b-a55b:free` 10/10
PASS (16 calls) and `cohere/north-mini-code:free` 8/10 PASS (30 calls).
`google/gemma-4-26b-a4b-it:free` failed with 429 from the provider. This is a
machine-selection result on the dev split, **not accuracy**, and a 2/10 difference
is not meaningful. The model for the GATE 2 rerun and phase 8–9 was not decided.

**Modal endpoint (10 Nov):** `verifix-qwen38`, from `Qwen/Qwen3.8-27B` revision
`1d4bf0f2ff6012fd82039f2fa52739d0dd7c60c0`, H200 GPU preset (about $4.6–4.9/h),
scales to zero when idle. It never received a pipeline request, and it was not
certain the $30 credit covered it.

**DGX, 25 Nov (user output):** `nvidia-smi` no longer showed `ERR!` (68°C, before
85°C), and a process used GPU memory, including `llama-server` 14.6 GB and several
`python` processes. GPU utilization 95%, so the GPU was shared. Shared Ollama on
port 11434 was not loading a model (`/api/ps` empty), so `llama-server` was not
from this server or had already detached. Candidate model digests:
`qwen3.8:latest` `aaee06c39dcf` (17.7 GB), `qwen3.6:35b-a3b` `a7eb95c53bcf`
(22.6 GB), `gemma4:26b-a4b-it-qat` `2dd70431afed` (15.6 GB).

Speed test (25 Nov, user output, short XNOR prompt, `think: false`, max 200
tokens, GPU shared): `qwen3.8:latest` (27.3B Q4_K_M) **fully in GPU**
(`size_vram` = `size` = 18.6 GB), load 16.1 s, **5.6 token/s** (46 tokens).
`qwen3.6:35b-a3b` loaded in 101.9 s, 1.6 token/s (44 tokens), slower than expected
for an MoE model; `size_vram` was not checked and the 27B model was still loaded,
so the cause is unknown. The sample is small and the GPU was shared, so this is
**not an official speed number**.

Through the tunnel `ssh -L 11435:localhost:11434` (opened by user, 25 Nov):
**v1 pipeline Prob012 (dev) PASS**, 1 call, 32.3 s including model load, 455 input
tokens / 40 output, `finish_reason=stop`, no thinking block
(`FIXER_REASONING_EFFORT=none`), `results/dgx_smoke/`. A trial, not a number.
Prompt reading speed (native API, 20 output tokens): 2,596 tokens in 16.1 s
(162 token/s) and 10,426 tokens in 50.3 s (207 token/s); output dropped to 3.4
and 2.5 token/s at that context length. Consequence: rewriting a module of
hundreds of lines (thousands of output tokens) does not fit the 300 s limit, so
on DGX the v3 edit format is mandatory, and K0 `regen` at tier X is not viable.

**DGX unreachable from the afternoon of 25 Nov** (user output: `ssh` and
`Test-NetConnection` port 22 timed out, ping failed, from the same network as the
tunnel that worked that morning). Cause unknown. The F1 run waited for DGX.

**10 dev-pair comparison (25 Nov), same rules as 10 Nov except thinking off:**
Qwen3.8 on DGX 9/10 PASS, 9/10 PASS at round 1 touching the bug line (Nemotron
9/10 and 10/10), 24 calls, 19 minutes, 0 service errors. Failure: `Prob113`
(`FAIL max_iters`, same answer repeated). The difference is not meaningful; this
is machine selection, **not accuracy**. `results/dgx/compare_qwen38/`.

**DGX as compute machine (27 Nov):** the setup notes were removed by user
decision on 1 Dec. Historical facts: aarch64, 20 cores, 121 GB RAM. Icarus 13.0
(tag `v13_0`) and Yosys 0.66 (tag `v0.66`) were built without sudo in `~/vfx`
(±2.7 GB of the 15 GB quota). On DGX: **2918/2918 tests passed**, and **offline
replay 719/719 records identical** to the laptop (k3_dev, f4_ladder, F6 Core/O/R).
Official numbers remain from the laptop.

---

## 7. Phase status and remaining work

“Week” in old documents means a **work phase**, not a calendar week. Phases 1–6
were done 5–12 Oct 2026.

**v1 phases (archive):**

| Phase | Content | Status |
|---|---|---|
| 1 | Install Icarus, patch testbenches, GATE 1 | ✅ Done |
| 2 | Bug injector | ✅ Done (737 pairs rebuilt 2 Nov) |
| 3 | Agent A | ✅ Done, rules frozen 2 Nov |
| 4 | Agent C | ✅ Done (false-PASS bug fixed 2 Nov) |
| 5 | Agent B + testbench lock | ✅ Done (spec leak fixed 2 Nov) |
| 6 | Orchestrator + rollback + hard limits | ✅ Done |
| — | Cleanup: dataset rebuild, validity audit and fixes | ✅ Done 2 Nov |
| — | Pre-GATE 2 audit: loop/cache, Agent C, tb_guard, scripts | ✅ Done 5 Nov |
| 7 | **GATE 2:** automatic pipeline on 30 pairs + escalation | ✅ **PASS 6 Nov**, but must be rerun on a tool-free path (§6d) |
| 8 | Main experiment: 40 pairs **with** Agent A (heldout) | 🔴 **Paused since ±15:15, 6 Nov.** Free quota ran out; audit found the model could read answer keys (§6d). 34/40 final, 6 not final, secondary group 0/10. Do not quote. **Do not `--resume` in this folder** |
| 9 | Comparison experiment: 40 pairs **without** Agent A | ⬜ `--no-agent-a` exists, run not approved |
| 10–11 | Report + demo practice | ⬜ |

**Since 25 Nov 2026, phases 8–11 are replaced by Blueprint v3** (user decision).
v1 results are archived and not merged with v3. Phase 9 `--no-agent-a` is equivalent
to K1 `no-location` in v3.

| v3 phase | Content | Status |
|---|---|---|
| F0 | Preparation: archive v1 results, install Yosys, lock `http`, decide model/quota | ✅ **Model decided by user 25 Nov: `qwen3.8:latest` (digest `aaee06c39dcf`, 27.3B Q4_K_M) on shared Ollama DGX, thinking off (`FIXER_REASONING_EFFORT=none`), seed 42, temperature 0**, through a user-opened tunnel. No daily quota. ✅ **Done 25 Nov:** Yosys 0.66 installed (`C:\msys64\ucrt64\bin\yosys.exe`; `equiv_make` Prob012: same code and `a == b` equivalent, buggy code not); v1 results labeled archive in `results/README.md`; v3 results must be in `results/v3/` and `run_pipeline.py` rejects non-`http` backends there (`src/official_run.py`) |
| F1 | Zero experiment: Tier X400, `--oracle-loc` and `--regen`, K0/K1/K4 on 20 dev pairs, **Gate H** | ✅ **Run 25 Nov evening** (`Documentation/F1/Done.md`, `results/v3/f1/`). Dev, not accuracy. S: K1 20/20, K4 20/20, K0 16/20 (12/20 in the first run because of a K0 loop bug; rerun in `results/v3/f1_k0fix/`). **X400: K4 20/20, K1 17/20, 15 points = exactly the Gate H threshold → rule says: continue**, but only 3 pairs, McNemar p = 0.25, K4 at ceiling. No false pass detected: S proven EQUIVALENT (K0 15/16, K1 19/20, K4 19/20, rest UNKNOWN); X400 formal always UNKNOWN, candidate text exactly equal to reference K1 15/17 and K4 18/20, rest only “not refuted”. First-answer PASS X400: K4 19, K1 16. **Post-result extension (rules committed before the run, `Documentation/F1/Plan.md`): 27 reserve pairs K4 26 vs K1 24; combined 47: K4 46 vs K1 41 = 10.6 points (6 vs 1 discordant, McNemar p = 0.125), first answer 45 vs 38 → rule says: F3 directly.** 0 service errors. Preparation: rules written before the run in `Documentation/F1/Plan.md`. Change from blueprint: Tier X uses neutral names + mixing + chaining (user decision), K0 only at Tier S, no escalation, F1 primary metric = pass (final judge only in F2). X400: **47/48 pass the four checks in §5.2** (`data/stitched/X400/manifest.json`, deterministic build). Backward name tracing from failing outputs: the bug directly writes the failing output in 18/20 F1 pairs, median cone 3 of 68 fragments (`scripts/x_tier_cone_stats.py`), so simulator feedback already gives a strong location hint |
| F2 | Agent C v3: evidence package, graded score, final judge | ✅ **25 Nov** (`Documentation/F2/Done.md`). Valid evidence package 737/737, no internal reference signal names. Formal (Yosys, `clk2fflogic`, X-init): reference vs reference 142 EQUIVALENT / 14 UNKNOWN / **0 DIFFERENT**; buggy code 704 DIFFERENT / 28 UNKNOWN / 5 EQUIVALENT (4 `sens_drop` + 1 explicit `x`, formal blind spots, checked manually); X400 buggy 42/47 DIFFERENT, EQUIVALENT not reached at 400 lines. Fresh stimulus (seed 7001–7003) 156/156 PASS. **correct** = pass + fresh stimulus + not DIFFERENT. Internal DUT signals not yet used. Evidence package not yet used in the F1 prompt |
| F3 | Agent A v3 evidence-based, frozen before heldout | ✅ **25 Nov** (`Documentation/F3/Done.md`). Cone + Ochiai + distance, input only code + log. Bug fragment always in the cone intersection (737/737 S, 47/47 + 386/386 + 238/238 X400). Tuned only on 386 X400 dev pairs (Ochiai 1, distance 1, lint 0; lint contributes nothing), **frozen at commit `50072b9`**. **Heldout X400 (238): Top-1 fragment 58.8% / Top-3 81.0% / MRR 0.721**, vs “direct writer of failing output” 44.4% / 54.9%, v1 29.0% / 48.7%, random 1.2%. Median cone 28 of 253 lines. Heldout S (272): v3 59.3% vs **v1 71.7%** (v1 wins on short modules). Weak for bugs far from output (`posedge_to_negedge` 18%, `if_negate` 37%). **K3 quick test (26 Nov, dev, 47 X400, rules committed before run `13e00f3`, `Documentation/F3/Done.md`): K3 45/47 vs K1 41 vs K4 46** (K3 vs K1 5:1 discordant, p = 0.22; K3 vs K4 0:1). Correct (final judge) K3 45/45: fresh stimulus all pass, formal UNKNOWN (X400), text equal to reference 41/45, 2 clearly equivalent (parentheses, `~&`), 2 not refuted (Prob070, Prob118, same as F1). First-answer PASS K3 39 vs K1 38 vs K4 45: localization helps in 5 pairs but traps the model in the wrong fragment in 4 `posedge_to_negedge` pairs; the ladder saves all but Prob121. Top-1 contains bug 41/47 (dev). Input for the F4 ladder, not a claim |
| F4 | Agent B v3 (search-and-replace edit, guard v2) + escalation ladder | ✅ Edit format built before F1 (25 Nov): `EDIT a-b / OLD / NEW / END` with line numbers and verified OLD (not pure search-and-replace, because duplicate lines like Prob113 are ambiguous), max 5 lines, adding statements allowed (`src/edit_format.py`). 737/737 S answer keys and 47/47 X400 pass as edits. **26 Nov (`Documentation/F4/Plan.md`, commit `f2e438e`, rules before run):** prompt still full module + log (user decision; local context/evidence package not used); ladder `K3v2` = v1 + (a) edits outside the region but still in the cone are opened + (b) repeated answers shift the remaining schedule up; offline replay (`run_f1.py --offline`) k3_dev 47/47 records identical with no model calls. **Ladder test (26 Nov, `Documentation/F4/Done.md`, dev, 40 new X400_tune pairs, 20 top-1 misses / 20 hits):** correct miss K3 15 / K3v2 13 / K1 12, hit K3 17 / K3v2 17 / K1 15; 89/89 passes also pass fresh stimulus (0 false pass, formal UNKNOWN). K3v2 vs K3 0:2 (p = 0.5) → **rule: keep v1, v2 is a negative result** (rule (b) skipped ladder step 2, where v1 passed). K3 vs K1 total 7:2 (p = 0.18); in the miss stratum K1 passes more often on the first answer (9 vs 2). Strata must not be merged into one rate. ✅ **Done 26 Nov. Agent B + orchestrator frozen** (ladder `K3` v1) at commit **`2034914`**. **Full frozen list (changing one invalidates F6):** `src/agent_a_v3.py` + `eval/agent_a_v3_freeze.json`, `src/agent_b_v3.py`, `src/agent_b_fixer.py`, `src/repair_v3.py`, `src/edit_format.py`, `src/agent_c_validator.py`, `src/orchestrator.py`, `src/spec.py`, `src/final_judge.py`, plus data/manifests in `eval/f6_benchmark_sha256.json` |
| F5 | Benchmark freeze: Tier O, manifests, Tier R feasibility | ✅ **26 Nov** (`Documentation/F5/Done.md`, plan `cd05341` before sampling). **Tier O:** 6 one-line operators (`src/inject_o.py`, separate registry), 950 valid pairs (`data/injected_o/`); assign_drop and K2 dropped (user decision). **X150 heldout** 239/272. **F6 sample frozen before run** (`cea96fc`, hashes in `eval/f6_benchmark_sha256.json`): Core 40 random heldout pairs (seed 5150) valid at S/X150/X400; Tier O 30 (5/operator, seed 5151) at OS + OX400; **Tier R feasible: 16/21 CirFix single-module scenarios** (`data/tier_r/`, MIT), sdram 3 dropped (parameters, inout), 2 failed (does not compile; random stimulus does not trigger). Tier R: 12/16 answer keys ≤5 lines; final judge sane (correct 16/16, buggy 0/16, after 2 harness reset bugs fixed before run). 4 VerilogEval debug problems put code in the spec (leak in old Tier S, 9 pairs; never in F6). Replay k3_dev + f4_ladder identical after runner changes. No model calls or Agent A evaluation in F5 |
| F6 | Main experiment (Core package first) | ✅ **26–27 Nov** (`Documentation/F6/Done.md`, plan `fae2cf2` before run; frozen files unchanged since `2034914`; 0 LIMIT: Core 400, O 120, R 32 runs). **Core (40 heldout pairs, % correct):** S K0 62.5 / K1 90.0 / K3 90.0 / K4 97.5; X150 K1 70.0 / K3 75.0 / K4 90.0; X400 K1 67.5 / K3 70.0 / K4 80.0. **Primary K3 vs K1:** 0 / +5 / +2.5 points (S/X150/X400), all p ≥ 0.6, cluster interval contains 0 → **no detected benefit of Agent A + ladder**. **Primary K4 vs K1:** +7.5 (p 0.25) / **+20 (p 0.0215, interval 5.0–35.9)** / +12.5 (p 0.18, interval 2.7–23.1) → same direction in all tiers (3:0, 9:1, 7:2), significant only at X150 with the planned test (McNemar), and does not pass Bonferroni for 6 tests. Agent A top-1 contains bug 24/40. Exploratory: K3 vs K4 −7.5/−15/−10; K0 vs K1 (S) −27.5 points p 0.019. **Tier O** (exploratory): OS K1 20 / K3 19, OX400 K1 12 / K3 13 of 30; top-1 only 12/30. **Tier R:** K1 8/16 = K3 8/16, identical pairs (top-1 14/16). False passes 5 of 402 PASS. **Finding 27 Nov:** the final judge depends on wall-clock time (Yosys >300 s → UNKNOWN → counted correct), so a cell can shift by ±1 (S K3, X150 K4 36→37 when re-judged); user decision: official numbers stand, robustness test without time limit follows on DGX. Results `results/v3/f6_{inti,o,r}/f6_report.md`. **Robustness 1 Dec:** Tier O only, see §5 |
| F7 | Report and demo | 🟡 Plan 27 Nov (`Documentation/F7/Plan.md`). **27 Nov:** citations checked against PDFs (`Documentation/F7/Done.md`, HDL-FixBench removed); figures + tables from scripts (`scripts/f7_figures.py`, `scripts/f7_tables.py`); **English report draft** `Documentation/F7/Done.md` (judge robustness still running). **F7a** (semester 1): report + English slides, free format, from F0–F6. **F7b** (semester 2): FPGA emergency-brake demo, buggy vs VeriFix output, in a separate `demo/` folder outside the benchmark; board model unknown. Semester 2 research not decided |

**Timeline (user correction 27 Nov):** the project runs **two semesters**. Semester
1 final term (±20 Dec 2026): report + slides (F7a, English). FPGA demo in semester
2 final term (±early June 2027); project finishes ±May 2027 (F7b). The old estimate
“finish ±20 Dec 2026” no longer applies. Plan: `Documentation/F7/Plan.md`.

**Core research (v3) is in F6: K3 (Agent A + ladder) vs K1 (no location), with K4
(oracle location) as the upper bound.** Primary metric: **correct** (pass testbench
+ fresh stimulus + not formal DIFFERENT). Results: §5 and
`Documentation/F6/Done.md`. (Before 25 Nov: phase 8 vs 9 with round-1 PASS,
already replaced.)

---

## 8. v1 target numbers (archive)

These targets are from the v1 plan. Official v3 results: §5 (F6 rows) and §7 F6.

| Measure | Target | Comparison |
|---|---|---|
| Localization Top-3 | 55–70% | **71.7%** (heldout) ✅ |
| Bug successfully repaired | 30–50% (v1 target, withdrawn) | ~~HDL-FixBench 40.3%~~ not verified (paper not found), do not cite. Verified comparison: CirFix 16/32 correct (PDF checked 27 Nov). GATE 2 29/30 on dev split (v1, not official). **F6 (v3, heldout, % correct K3):** S 90.0, X150 75.0, X400 70.0; Tier O 63.3/43.3; Tier R 50.0 |
| Testbench never changed by AI | 100% | Guaranteed by `tb_guard` |
| Time per repair | < 1 minute | GATE 2: median 22.6 s, 23/30 under 60 s, max 1091.8 s. One AI call can hit the 300 s limit |

---

## 9. Limitations (honest)

Items 3, 4, 7, 8, 9, 10 are **v1 (archive)**. Items 1, 2, 5, 6, 11–14 apply to v3.

1. Core bugs are **synthetic** (automatic mutation, 12 types). **Since F6 (27 Nov)**
   Agent A is also tested outside those 12 operators: Tier O (6 new operators) top-1
   contains bug 12/30, Tier R (16 human CirFix bugs) 14/16. Tier R is small and the
   modules are short.
2. Modules are small (VerilogEval exercises), not real chips.
3. **(v1 only; v3 uses seed 42 + temperature 0 and records tokens.)** Free model via
   CLI: `temperature=0` cannot be forced, so results can differ per run. Damped by
   replay cache.
4. (v1 only) Tokens are not recorded (CLI backend does not return usage).
5. Agent C feedback is limited to testbench hints per output (which output is
   wrong, how many times, first time), without signal values. (Before 5 Nov it was
   only “mismatch detected at time #5”.)
6. Some testbenches cannot see timing bugs (example: Prob053).
7. Escalation (since 6 Nov) only widens the list to all code lines, because Agent A
   is deterministic and its rules are frozen. With a 900 s limit, a pair whose bug
   line is outside the list can run out of time before round 2.
8. (v1; in v3 the model was chosen by the user 25 Nov: `qwen3.8:latest`) The model
   selection experiment (3 models × 10 problems) was not done. The v1 model was
   `big-pickle` because it was available and free.
9. Line guard (5–6 Nov) only allowed token changes inside suspect lines, max +3
   tokens per line. This fits one-token mutation bugs in the dataset but is too
   strict for real bugs whose fix needs a new statement. Syntax-based guards cannot
   close every neutralization trick, so analysis still checks whether the patch
   touches the bug line.
10. Model timeouts often appear when the bug line is not in the suspect list (small
    sample, cause still a guess). Model latency varies between runs. Timed-out
    sessions appeared to use many tools (§6d); the link is not proven.
11. The formal judge (Yosys) has two blind spots: incomplete sensitivity lists and
    explicit `x` in the candidate are judged EQUIVALENT although simulation differs
    (5/737 buggy code, F2). At 400 lines EQUIVALENT is not reached, so “correct” at
    Tier X rests on fresh stimulus from the same generator as the feedback
    testbench.
12. Tier X400 is shallow: in 18/20 F1 pairs, the bug line directly writes a failing
    output, and simulator feedback names that output. Real designs are usually
    deeper.
13. With seed 42 and temperature 0, repeated answers are often identical even when
    rejected-attempt history is sent. A budget of 5 answers is roughly equivalent
    to a few distinct attempts.
14. F6: N = 40 pairs (22 problems) is enough for effects of ±20 points, not ±5.
    “K3 does not help” means **not detected**, not proven zero. Frozen Agent A
    generalizes poorly to new operators (Tier O top-1 12/30).

---

## 10. Short glossary

Definitions of “Top-1 / Top-3” (per line), “Line guard”, and “Escalation” below are
**v1 (archive)**. v3 terms (K0–K4, ladder, EDIT block, correct / DIFFERENT /
EQUIVALENT / UNKNOWN, Tier S/X/O/R, false pass): Blueprint v3 §4–§6 and
`Documentation/GLOSSARY.md`.

| Term | Simple meaning |
|---|---|
| **Testbench** | “Checker” code: feeds inputs to the module and compares outputs with the correct answer |
| **Mismatch** | A moment when the module output ≠ the correct output. 0 mismatches = pass |
| **Mutation / operator** | A systematic way to break code, e.g. `logic_invert` adds `~`, `if_negate` flips an `if` condition |
| **Bug pair** | One file containing: buggy code + correct code + bug line (answer key) |
| **Top-1 / Top-3** | % of cases where the actual bug line is in Agent A’s top 1 / top 3 guesses |
| **MRR** | Mean of 1/rank. Rank 1 → 1.0; rank 2 → 0.5; rank 4 → 0.25. Closer to 1 is better |
| **Line guard** | A guard in Agent B: the AI answer is rejected if it changes lines outside the suspect list, inserts/deletes code lines, adds a statement on one line, or adds more than 3 tokens to one line |
| **Escalation** | If all round-1 iterations fail, round 2 may change all code lines |
| **Replay cache** | AI answers are stored in `<out>/fix_*.json`; the same prompt does not call AI again. Rejected attempts are included in the next prompt, so failed answers are not replayed |
| **Rollback** | If a new repair is worse, return to the best previous version |
| **tb_guard / hash** | Testbench “fingerprint”; if it changes, someone cheated → `TAMPERED` |
| **VCD** | Recording of all signal values during simulation |
| **GATE** | A go/no-go checkpoint in the plan |
| **In-distribution** | Tested on the same kind of data used to design the system |
| **Ablation / comparison experiment** | Turning off one component (Agent A) to show whether it helps |
