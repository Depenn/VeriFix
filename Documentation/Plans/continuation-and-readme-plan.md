# VeriFix — Folder Documentation and Project Continuation Plan

> **Status: executed 1 December 2026, kept as a planning record.**
> This is the English version of the plan written before the documentation pass.
> Some details describe the pre-execution state (for example “no root README”).
> The current state is described by `README.md`, `Documentation/GLOSSARY.md`,
> `Documentation/ARCHIVE.md`, and `Documentation/FROZEN.md`.

Scope: (A) README and file inventory for every logical folder, (B) continuation of
the research/engineering work at priorities P0–P3.

---

## 0. Executive summary

The project is strong on experimental discipline (F0–F6, freezing, hashes, replay),
but repository navigation depended on `AGENTS.md`, `VERIFIX-FACTS.md`, and reading
the code. There was no root README; `results/README.md` only explained the top
level; `src/`, `tools/`, `scripts/`, `tests/`, `eval/`, `data/`, `Dataset/`, and
`Documentation/` had no file index.

This plan:

1. Defines READMEs for **logical folders**, not every leaf folder with thousands of
   generated files.
2. Makes each README explain every file/folder, the frozen/archive status, how to
   run or regenerate, and links to the source of truth.
3. Avoids breaking `ls | wc -l` checks, manifest hashes, or frozen files.
4. Continues the project in this order: oracle validity → localization quality →
   generalization → product.

Execution result: all planned READMEs were created, the archive was indexed, and
the cleanup/translation work was committed in five logical commits plus the
`requirements.txt` commit.

---

## 1. Goals

### 1.1 Documentation
- Every logical folder has a `README.md` answering:
  - what the folder is for,
  - which files/folders it contains,
  - what may be edited and what is frozen,
  - how to run or regenerate it,
  - which document is authoritative.
- Every code, script, and document file has a one-line explanation in its folder
  README.
- Generated data (thousands of files) is explained by **naming pattern + schema**,
  not one README per file.
- No duplicated numbers: results stay in `VERIFIX-FACTS.md`.

### 1.2 Project
- P0: make the measurement trustworthy (judge, oracle, environment).
- P1: improve Agent A localization and statistical power.
- P2: generalize the benchmark and reduce cost.
- P3: a no-correct-code mode and a product path.

---

## 2. Principles that must not be broken

1. **FACTS remains the source of truth.** READMEs do not replace
   `VERIFIX-FACTS.md`; they point to it.
2. **Do not change frozen files** (`src/agent_a_v3.py`, `agent_b_v3.py`,
   `agent_b_fixer.py`, `repair_v3.py`, `edit_format.py`, `agent_c_validator.py`,
   `orchestrator.py`, `spec.py`, `final_judge.py`, `tools/stitch.py`,
   `eval/agent_a_v3_freeze.json`, `eval/f6_benchmark_sha256.json`).
3. **Do not change the body of Blueprint v3 or
   `Documentation/F1–F6/*Rencana.md`.** Adding a README in the same folder is fine;
   editing the Rencana content is not.
4. **Do not move or rename documents**, and do not change FACTS section numbers.
5. **Do not add files to folders that are counted directly**, because that breaks
   the FACTS checks:
   - `ls data/injected | wc -l` = **737**,
   - `ls data/injected_o` = **951** (950 pairs + manifest),
   - `ls data/stitched/X400 | wc -l` = **48** (47 pairs + manifest),
   - `ls Dataset/Verilog-eval/*_test.sv | wc -l` = **156**.
   Put documentation in the parent (`data/README.md`, `Dataset/README.md`).
6. **Do not put a README in every pair folder**
   (`data/stitched/<tier>/<pair>/`, `data/tier_r/<scenario>/`,
   `results/v3/<run>/<tier>_<cond>/`, `eval/a3_cache/<tier>/`). One README at the
   parent plus the naming pattern is enough.
7. **READMEs are short and operational.** File table, commands, links. Do not copy
   result numbers; link to FACTS §5/§7.
8. **Language:** active docs and READMEs are English; frozen originals keep their
   language; F7 report is English.
9. **Every README states its status:** official v3, v1 archive, frozen, generated,
   or obsolete.

---

## 3. README scope decision

### 3.1 What “every folder” means
READMEs were created for **logical folders**:

- repository root,
- `src/`, `tools/`, `scripts/`, `tests/`, `eval/`, `data/`, `Dataset/`, `results/`,
- `results/v3/` and every run folder inside it,
- `Documentation/` and every phase/plan/archive subfolder,
- `Documentation/F7/tables/`, `Documentation/F7/figures/`,
- `eval/a3_cache/`, `data/stitched/`, `data/tier_r/`,
- `Dataset/Verilog-eval/`, `Dataset/patched/`, `Dataset/HDLBits_solution/`.

### 3.2 What did not get a per-folder README
- `data/injected/` (737 files) — explained in `data/README.md`.
- `data/injected_o/` (951 files) — explained in `data/README.md`.
- `data/stitched/<tier>/<pair>/` — explained in `data/stitched/README.md`.
- `data/tier_r/<scenario>/` — explained in `data/tier_r/README.md`.
- `results/v3/<run>/<tier>_<cond>/` — explained in the run README.
- `eval/a3_cache/<tier>/` — explained in `eval/a3_cache/README.md`.
- `Dataset/*/` leaves — explained in `Dataset/README.md` and the subfolder README.

Reason: keep the file count manageable, avoid stale documentation, and avoid
changes that interfere with hashes or count checks.

---

## 4. README structure that was created

Legend: `[+]` new, `[~]` extended, `[!]` restore decision.

```text
[+] README.md
[~] results/README.md
[+] Documentation/README.md
[+] Documentation/GLOSSARY.md
[+] Documentation/ARCHIVE.md
[+] Documentation/FROZEN.md
[+] Documentation/Plans/README.md
[+] Documentation/Plans/continuation-and-readme-plan.md
[+] Documentation/Plans/cleanup-english-plan.md

[+] src/README.md
[+] tools/README.md
[+] scripts/README.md
[+] tests/README.md
[+] eval/README.md
[+] eval/a3_cache/README.md
[+] data/README.md
[+] data/stitched/README.md
[+] data/tier_r/README.md
[+] Dataset/README.md
[+] Dataset/Verilog-eval/README.md
[+] Dataset/patched/README.md
[+] Dataset/HDLBits_solution/README.md

[+] results/v3/README.md
[+] results/v3/<every-run>/README.md

[+] Documentation/F1/README.md … Documentation/F7/README.md
[+] Documentation/F7/tables/README.md
[+] Documentation/F7/figures/README.md
```

The `Documentation/Week 1–8/`, `Perbaikan Validitas/`, `Audit Pra-GATE 2/`, and
`DGX/` folders were removed, so they have no README.

---

## 5. README template

Each README uses this structure (shortened for small folders):

```markdown
# <Folder>

> Status: official v3 / v1 archive / frozen / generated / obsolete
> Source of truth: `VERIFIX-FACTS.md` §...

## Purpose
One paragraph: what this folder is for and who reads it.

## Contents
| File / folder | Type | Purpose | Status |
|---|---|---|---|
| `...` | code / data / document / result | ... | frozen / free / generated |

## How to run or regenerate
```bash
command
```

## Input / output
- Input: ...
- Output: ...

## Do not change
- ...

## Related documents
- `...`
```

For data folders, replace “Contents” with **naming pattern + schema**:

```markdown
## Naming pattern
`<problem>__<operator>__L<line>.json`

## Schema
| Field | Meaning |
|---|---|
| `problem` | ... |
```

For result folders, add:

```markdown
## Result contents
- `summary.csv` — one row per pair × condition.
- `run_config.json` — model, digest, seed, conditions, pairs file.
- `report.json` / `f6_report.json` — metrics and comparisons.
- `<tier>_<cond>/fix_*.json` — model replies (cache).
- `<tier>_<cond>/run_*.json` — step records.
- `work/` — candidates and logs (not committed; recreated by replay).
```

---

## 6. Folder and file inventory

This section records the inventory that was used to write the READMEs. The actual
per-folder file tables are in the READMEs; this is the high-level map.

### 6.1 Repository root

| File | Purpose | Status |
|---|---|---|
| `AGENTS.md` | AI instructions: source of truth, document map, frozen files, commands | free |
| `VERIFIX-FACTS.md` | Source of truth for scope, architecture, numbers, phase status | **authoritative** |
| `README.md` | Project orientation, quick start, repository map | active |
| `requirements.txt` | Python dependencies | active |
| `VeriFix-Project-Details(new).md` | Blueprint v3 (Indonesian, authoritative) | plan |
| `VeriFix-Project-Details(new).en.md` | English reading translation | translation |
| `.gitignore` | Work artefacts, `.env`, assembled data | free |
| `.gitattributes` | Line-ending rules for hashed data | free |
| `.vscode/settings.json` | Env-file setting | free |
| `CLAUDE.md`, `.env.example` | Assistant pointer and env example | restored |

### 6.2 `src/` (14 files)

| File | Purpose | Status |
|---|---|---|
| `agent_a_localizer.py` | Agent A v1: regex + begin/end, up to 10 suspect lines | v1 comparator |
| `agent_a_v3.py` | Agent A v3: fragments, cones, Ochiai + distance | **frozen** |
| `agent_b_fixer.py` | v1 model client and full-module prompt | **frozen** |
| `agent_b_v3.py` | Agent B v3 prompt/client (EDIT, K0/K1/K3/K4) | **frozen** |
| `agent_c_validator.py` | Agent C: Icarus, PASS/FAIL, feedback, graded score | **frozen** |
| `edit_format.py` | EDIT parser and guard v2 | **frozen** |
| `evidence.py` | VCD evidence package (not used in the prompt yet) | free |
| `final_judge.py` | Fresh stimulus + Yosys formal judge | **frozen** |
| `inject.py` | 12 v1 mutation operators | rules frozen |
| `inject_o.py` | 6 Tier O operators | rules frozen |
| `official_run.py` | Rejects non-http runs under `results/v3/` | free |
| `orchestrator.py` | v1 loop, rollback score, attempt summary | **frozen** |
| `repair_v3.py` | v3 loop, K3 ladder, budget, hash checks | **frozen** |
| `spec.py` | Reads the original VerilogEval spec | **frozen** |

### 6.3 `tools/`

| File | Purpose | Status |
|---|---|---|
| `build_dataset.py` | Build 737 Tier S pairs | v1; Windows paths |
| `build_tier_o.py` | Build 950 Tier O pairs | v1; Windows paths |
| `build_tier_x.py` | Assemble Tier X and run four checks | active |
| `gate1.py` | v1 GATE 1 check | historical |
| `gen_diff_tb.py` | Differential testbench generator | active |
| `oracle_check.py` | v1 correct-code check | historical |
| `parse_vcd.py` | VCD parser | v1 |
| `patch_testbench.py` | Make upstream testbenches Icarus-compatible | v1 |
| `stitch.py` | Module parser and Tier X assembler | **frozen** |
| `tb_guard.py` | Hash 156 testbenches + 156 references | v1, still used |
| `tier_r_cirfix.py` | Adapt 16 CirFix scenarios | v1; Windows paths |

`tools/dgx/` was removed.

### 6.4 `scripts/`

| File | Purpose |
|---|---|
| `run_f1.py` | Official v3 harness |
| `run_pipeline.py` | v1 harness |
| `f1_report.py`, `f4_report.py`, `f6_report.py` | Phase reports |
| `f6_robust_judge.py` | Re-judge PASS without a wall-clock limit |
| `f7_tables.py`, `f7_figures.py` | Generated report assets |
| `f2_judge_selfcheck.py`, `f2_evidence_check.py` | F2 checks |
| `audit_validator.py`, `leak_ablation.py`, `compare_backends.py` | v1 audits |
| `select_f1_pairs.py`, `select_f4_pairs.py`, `select_f6_pairs.py` | v3 sampling |
| `select_gate2_pairs.py`, `select_model_compare_pairs.py`, `select_phase8_pairs.py`, `select_phase8_miss_pairs.py` | v1/phase-8 sampling |
| `x_tier_cone_stats.py` | Tier X cone statistics |
| `check_docs.py` | README/link/count documentation check |

### 6.5 `tests/` (19 files)

Tests cover Agent A v3 freeze, CLI sandbox, EDIT/guard, final judge, v1 line guard,
GATE 2, HTTP backend, mutation operators, Agent A v1, official-run guard,
orchestrator, phase 8, repair loop, spec leakage, tb_guard, Tier O/R, v3 leakage,
and validator verdicts. Run with `python -m pytest tests -q`.

### 6.6 `eval/`

| Item | Purpose |
|---|---|
| `agent_a_v3_eval.py` | Cache, soundness, eval, tune Agent A v3 |
| `localizer_eval.py` | Agent A v1 evaluation |
| `gate2_report.py`, `phase8_report.py` | v1 reports |
| `statements.py` | Statement/line utilities |
| `agent_a_v3_freeze.json` | Frozen commit and weights |
| `agent_a_v3_tune*.json`, `agent_a_v3_heldout_*.json` | Tuning and heldout results |
| `f6_benchmark_sha256.json` | Frozen F6 sample hashes |
| `*_pairs.txt` | Pair manifests |
| `a3_cache/` | Simulation logs for Agent A |

### 6.7 `data/`

| Folder | Content |
|---|---|
| `injected/` | 737 Tier S pairs |
| `injected_o/` | 950 Tier O pairs + manifest |
| `stitched/X400/` | 47 dev pairs + manifest |
| `stitched/X400_tune/` | manifest only; rebuild |
| `stitched/X150_heldout/` | manifest only; rebuild |
| `stitched/X400_heldout/` | manifest only; rebuild |
| `stitched/OX400/` | manifest only; rebuild |
| `tier_r/` | 16 CirFix scenarios + manifest + licence |

Schema and naming: `data/README.md`, `data/stitched/README.md`,
`data/tier_r/README.md`.

### 6.8 `Dataset/`

| Folder | Content |
|---|---|
| `Verilog-eval/` | 156 prompts, 156 references, 156 testbenches, problem index |
| `patched/` | Icarus-compatible copies |
| `HDLBits_solution/` | 202 HDLBits reference solutions |

The old empty `CVA6/` folder was removed.

### 6.9 `Documentation/`

| Folder | Content |
|---|---|
| `F1` | Zero experiment: plan, results, extension |
| `F2` | Agent C v3: evidence, graded score, final judge |
| `F3` | Agent A v3: localization, heldout, K3 quick test |
| `F4` | Agent B v3: edit format, guard v2, ladder |
| `F5` | Benchmark freeze: Tier O, X150, Tier R, F6 sample |
| `F6` | Main experiment |
| `F7` | Report, citations, tables, figures, demo plan |
| `Plans/` | This plan and the cleanup/English plan |
| `GLOSSARY.md`, `ARCHIVE.md`, `FROZEN.md` | Navigation and rules |

### 6.10 `results/`

| Path | Content |
|---|---|
| `README.md` | Top-level result guide |
| `tb_hashes.json` | 312 hashes |
| `f2_*.json` | F2 checks |
| `v3/` | Official v3 runs |
| `v3_*_run.log` | Raw run logs |

Each `results/v3/<run>/` has `summary.csv`, `run_config.json`, `report`/`f6_report`,
and cell folders with `fix_*.json` and `run_*.json`. `*_best.sv` and `work/` are not
committed; replay creates them.

---

## 7. Documentation work phases (D0–D7)

### D0 — Audit and decisions (0.5 day)
- Run `git status`; record the staged-deleted files.
- Decide restore vs delete.
- Decide logical-folder READMEs.
- Build the inventory.
- Output: `Documentation/README.md` first draft + decision list.

### D1 — Standard and root README (1 day)
- Write the root `README.md`.
- Write `Documentation/README.md`.
- Extend `results/README.md`.
- Put the README template in `Documentation/README.md` or the root README.

### D2 — Code READMEs (1–2 days)
- `src/`, `tools/`, `scripts/`, `tests/`, `eval/`, `eval/a3_cache/`.

### D3 — Data and Dataset READMEs (1 day)
- `data/`, `data/stitched/`, `data/tier_r/`.
- `Dataset/`, `Dataset/Verilog-eval/`, `Dataset/patched/`,
  `Dataset/HDLBits_solution/`.
- Do not put READMEs in counted data folders.

### D4 — Documentation READMEs (1 day)
- `Documentation/F1`–`F7`, `F7/tables`, `F7/figures`.
- Record that F2 and F3 have no full `Rencana.md`.

### D5 — Result READMEs (1–2 days)
- `results/v3/README.md` and every run folder.
- Explain replay to recreate `*_best.sv`.

### D6 — Cross-links and validation (1 day)
- Create `scripts/check_docs.py`.
- Run `pytest`, `tb_guard`, `check_docs`, and the frozen-file diff.
- Update `AGENTS.md` and `VERIFIX-FACTS.md` date/status.

### D7 — Publication and maintenance (ongoing)
- Commit READMEs in logical commits.
- Add `check_docs.py` to CI.
- Every new phase must add or update its folder README.

---

## 8. Project continuation (P0–P3)

### P0 — Validity and foundations (December 2026, parallel to F7a)
1. Finish the F6 judge robustness test for Core and Tier R (Tier O is done).
2. Audit the 5 false passes and a PASS/FAIL sample; compare with human review.
3. Testbench mutation testing: inject bugs into correct code, measure detection.
4. Replace the Yosys wall-clock dependency with a deterministic step/memory bound.
5. Lock the environment: `requirements.txt`, Icarus/Yosys versions, model digest.
6. CI: pytest + small dataset build + hash check + offline replay.
7. Clean git: restore/delete staged files; update FACTS; reconcile 2917/2918 tests.

**Done when:** F6 numbers can be reproduced from a clean repo; no frozen file
changes; the robustness report is complete; CI is green.

### P1 — Localization and statistics (January–February 2027)
1. Agent A: A3 time/internal signals, hybrid reranker, richer graph, line ranking.
2. Test on new data (not the heldout already used), pre-registered.
3. Increase the number of problems; power analysis; multi-seed/model replication.
4. Measure whether better localization raises “correct” (K3→K4 gap).
5. Context reduction (LocalV) as a new condition; measure tokens/time.

**Done when:** a localization effect is detected with CI, or there is strong
evidence that the effect is zero in this design; cost per repair is reported.

### P2 — Generalization and efficiency (March–April 2027)
1. Real bugs: full CirFix, RTL-Repair, HWE-Bench, commit-mined.
2. Multi-module/multi-file; X800; harder SystemVerilog.
3. Expand Tier O/R; stratify by operator/length.
4. Contamination audit; private/canary benchmark.
5. Cost per correct fix; model escalation; early stop/abstain.

**Done when:** results do not collapse on the new benchmark, and cost is measured.

### P3 — No correct code and product (Semester 2)
1. Self-checking testbench + formal properties + independent reference model.
2. Mode without `ref.sv`; claim only “pass + properties”.
3. Human-in-the-loop; confidence/abstention.
4. CLI/IDE/CI integration; security and licensing.
5. F7b FPGA demo (brake controller), separate from the benchmark.

**Done when:** the demo is honest, its limits are stated, and it does not claim
“correct” without an oracle.

---

## 9. Acceptance criteria

### Documentation
- [x] README exists in every logical folder in §4.
- [x] Every code/script/document file appears in its folder README.
- [x] Large data folders are explained by naming pattern + schema at the parent.
- [x] No README in `data/injected`, `data/injected_o`,
      `data/stitched/<tier>/<pair>`, `data/tier_r/<scenario>`,
      `results/v3/<run>/<cell>`, `eval/a3_cache/<tier>`.
- [x] `data/injected` = 737; `data/injected_o` = 951;
      `Dataset/Verilog-eval/*_test.sv` = 156; `data/stitched/X400` = 48.
- [x] All relative links are valid (`scripts/check_docs.py`).
- [x] READMEs do not contradict FACTS.
- [x] `AGENTS.md` document map updated.
- [x] `VERIFIX-FACTS.md` date/status updated; numbers unchanged.

### Code
- [ ] `python -m pytest tests -q` (not run in the execution environment; pytest
      and Yosys were unavailable).
- [x] `python tools/tb_guard.py verify`.
- [x] Frozen-file `git diff` is empty.
- [x] `results/v3` still contains only official http runs.
- [ ] CI running `check_docs.py` + pytest + hash (planned).

### Research
- [ ] P0 complete before Agent B optimization.
- [ ] P1 has pre-registration and new data.
- [ ] P2 has a new benchmark and cost.
- [ ] P3 does not claim “correct” without an oracle.

---

## 10. Risks and mitigations

| Risk | Mitigation |
|---|---|
| README in a data folder breaks `ls | wc -l` | Forbid READMEs in counted leaf folders; put them at the parent |
| Stale README | `check_docs.py` + mandatory update per phase |
| Conflict with the AGENTS document map | Add a “Folder / file index” row in AGENTS |
| Staged-deleted files are confusing | D0 decides restore/delete; update FACTS/AGENTS |
| Documentation becomes a new number source | READMEs only link to FACTS |
| Time runs out | Prioritize logical READMEs; data leaves use the parent |
| Frozen file touched | CI checks the frozen-file diff |
| Assembled data missing | README explains rebuild + hash check |
| Results cannot be re-judged | README explains offline replay to recreate `*_best.sv` |

---

## 11. Decisions (resolved)

| # | Question | Decision |
|---|---|---|
| 1 | README scope | Logical folders (not every leaf) |
| 2 | Staged-deleted files | Restore Blueprint v3; delete DGX and v1 archive |
| 3 | `results/audit_validator.csv` | Delete (user decision) |
| 4 | `Dataset/HDlBits_solution` | Keep and rename to `HDLBits_solution` |
| 5 | Frozen document translation | Separate `*.en.md` translations; originals authoritative |
| 6 | Runtime strings | Translate non-frozen output where safe; leave frozen output |
| 7 | Commit strategy | Five logical commits + one `requirements.txt` commit |
| 8 | `Documentation/F1–F7` names | Keep; add READMEs instead of renaming |

---

## 12. Recommended execution order

```text
D0  audit + decisions + inventory
D1  root README + Documentation/README + results/README
D2  src/tools/scripts/tests/eval READMEs
D3  data/Dataset/eval cache READMEs
D4  Documentation/F1–F7 READMEs
D5  results/v3 + per-run READMEs
D6  check_docs + validation + AGENTS/FACTS
D7  commit + CI

P0  oracle validity + environment
P1  localization + statistics
P2  generalization + cost
P3  no correct code + product
```

Documentation estimate: 5–7 workdays (executed in one session).
P0: 2–4 weeks (parallel to F7a).
P1: 6–8 weeks.
P2: 8–12 weeks.
P3: Semester 2.
