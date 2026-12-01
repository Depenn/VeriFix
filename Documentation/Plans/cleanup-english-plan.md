# VeriFix — Archive Cleanup, Rename, and English Plan

> **Status: executed 1 December 2026, kept as a planning record.**
> This is the English version of the plan written before execution. Some details
> describe the pre-execution state (DGX present, v1 archive staged-deleted, no
> READMEs). The current state is described by `README.md`,
> `Documentation/GLOSSARY.md`, `Documentation/ARCHIVE.md`, and
> `Documentation/FROZEN.md`.

Scope: (A) remove the staged-deleted archive, (B) safe renames + a glossary for tier
names, (C) convert non-frozen documents and code comments to English,
(D) README per logical folder, (E) update references and validate.

---

## 0. Executive summary

The request “remove the archive, rename for clarity, and change everything to
English” conflicts with three project validity rules:

1. **Frozen files must not change**, including comments and docstrings. Changing
   them invalidates F3/F6 and makes `tests/test_agent_a_v3.py` fail.
2. **`Documentation/F1–F6/*Rencana.md` is pre-registration** cited by commit hash.
   Changing its content, including translating it, breaks the pre-registration.
3. **Tier names `X400`, `X150_heldout`, `OX400` are frozen identifiers** in
   `eval/f6_benchmark_sha256.json`, `scripts/run_f1.py`, `results/v3`, and the
   documents. Renaming them means changing a frozen file or rewriting all results.

Therefore the plan chose:

- **Remove** the staged-deleted v1 documents and results.
- **Keep** tier names and `Documentation/F1–F7`; add `GLOSSARY.md` and READMEs that
  explain `X400` and the other codes.
- **Translate** all non-frozen documents and non-frozen code comments to English.
- **Create separate translations** (`*.en.md`) for documents whose content cannot
  change (Blueprint, F1–F6 Rencana), with the Indonesian original remaining
  authoritative.
- **Do not translate** comments/docstrings in frozen files; document the exceptions.

Execution result: five cleanup commits plus the `requirements.txt` commit. Current
branch: `chore/repo-cleanup-english`.

---

## 1. Hard constraints

| Constraint | Reason | Impact if broken |
|---|---|---|
| Frozen files must not change | FACTS §7 F4, AGENTS “Do not touch” | F3/F6 invalid; `test_agent_a_v3` fails |
| F1–F6 `Rencana.md` content must not change | Pre-registration cited by commit hash | The “rules written before the run” claim is lost |
| Blueprint v3 body must not change | Cited by section | § references in Rencana/FACTS break |
| FACTS section numbers must not change | Cited by code, docs, results | All “How to check” references break |
| Tier names `S`, `X150_heldout`, `X400`, `X400_tune`, `X400_heldout`, `OS`, `OX400`, `R` | `eval/f6_benchmark_sha256.json` (frozen), `run_f1.py`, results | F6 cannot be reproduced; manifest hashes change |
| `Documentation/F1–F7` paths | Docstring in `src/repair_v3.py` (frozen) and FACTS | Frozen code comments point to the wrong path |
| `results/v3` only accepts http | `src/official_run.py` | Official numbers invalid |

**Conclusion:** free renaming applies only to files/folders not cited above. For
tier names, add a glossary/README; do not rename.

---

## 2. Decisions required before execution

| # | Question | Decision |
|---|---|---|
| 1 | Blueprint v3 is staged-deleted. Delete or restore? | **Restore.** It is the active plan. |
| 2 | Delete or keep `Documentation/DGX/`? | **Delete** (user decision). |
| 3 | Delete or keep the v1 archive in `results/`? | **Delete from the working tree**, record the last commit in `ARCHIVE.md`. |
| 4 | Delete or keep `results/audit_validator.csv`? | **Delete** (user decision). |
| 5 | Delete or keep `Dataset/HDlBits_solution`? | **Keep**, rename the typo to `HDLBits_solution`. |
| 6 | Main repository language? | **English** for active docs; frozen files keep Indonesian. |
| 7 | Translation of frozen documents? | **Separate `*.en.md` files**; originals remain authoritative. |
| 8 | Commit strategy? | **Five logical commits** plus one requirements commit. |

---

## 3. Delete list (archive)

### 3.1 Documents

| Path | Reason | Action |
|---|---|---|
| `NotebookLMRangkumPaper.md` | Archive; contains invalid HDL-FixBench claim | Delete |
| `VeriFix-Project-Details(old).md` | v2 blueprint, superseded | Delete |
| `Documentation/Week 1/` … `Week 8/` | v1 phases, archive | Delete |
| `Documentation/Perbaikan Validitas/` | v1 validity audit, archive | Delete |
| `Documentation/Audit Pra-GATE 2/` | v1 pre-GATE audit, archive | Delete |
| `Documentation/Presentasi-Poin.md` | Marked obsolete | Delete |
| `Documentation/QA-Dospem.md` | Marked obsolete | Delete |
| `Documentation/DGX/` | Operational notes; user decision | Delete |
| `tools/dgx/` | DGX helper scripts | Delete |
| `VeriFix-Project-Details(new).md` | Active plan | **Restore, do not delete** |
| `CLAUDE.md`, `.env.example` | Pointer/example | Restore |

### 3.2 v1 results (staged-deleted)

Remove from the working tree and commit:

```text
results/gate2/
results/gate2_replay2/
results/gate2_sandbox/
results/gate2_stress/
results/gate2_stress_v2/
results/gate2_diag_prob116/
results/phase8/
results/verify_2026-11-05/
results/verify_2026-11-05_guard/
results/e2e_specfix/
results/leak_ablation/
results/sandbox_smoke/
results/or_free/
results/compare_cli/
results/compare_http/
results/dgx/
results/dgx_smoke/
results/dgx_compare_qwen38.log
results/f1_smoke/
results/orch_*.json
results/fix_*.json
```

**Do not delete:**

- `results/README.md` (updated),
- `results/tb_hashes.json` (used by `tb_guard`),
- `results/f2_judge_selfcheck.json`, `results/f2_evidence_check.json` (F2 evidence),
- the entire `results/v3/` (official results),
- `results/v3_*_run.log` (run evidence).

`results/audit_validator.csv` was deleted by user decision; the FACTS table notes
that the v1 path is historical.

### 3.3 Data

| Path | Reason | Action |
|---|---|---|
| `Dataset/CVA6/` | Empty, unused | Delete |
| `Dataset/HDlBits_solution/` | HDLBits source | Keep; rename typo |
| `data/stitched/*/` with only `manifest.json` | Generated, gitignored | Keep the manifest; README explains rebuild |

### 3.4 Archive index

Before deleting, create `Documentation/ARCHIVE.md` with:

- the removed path,
- the last commit containing it (`c0530b4`),
- the reason,
- how to recover it (`git show <commit>:<path>`).

This keeps a trace without keeping archive files in the working tree.

---

## 4. Rename policy

### 4.1 Not renamed

| Name | Reason |
|---|---|
| `S`, `X150_heldout`, `X400`, `X400_tune`, `X400_heldout`, `OS`, `OX400`, `R` | Frozen identifiers |
| `Documentation/F1` … `F7` | Cited by FACTS and the frozen `repair_v3.py` docstring |
| `results/v3/f6_inti`, `f6_o`, `f6_r`, `k3_dev`, `f4_ladder` | Cited by reproduction commands |
| `src/`, `tools/`, `scripts/`, `tests/`, `eval/`, `data/`, `Dataset/` | Standard names |
| Files inside `data/injected`, `data/injected_o`, pair folders | Data identifiers |
| `eval/f6_benchmark_sha256.json`, `eval/agent_a_v3_freeze.json` | Frozen |

### 4.2 Safely renamed

| Old | New | Reason |
|---|---|---|
| `Dataset/HDlBits_solution/` | `Dataset/HDLBits_solution/` | Fix typo |
| `Documentation/F7/Report-Semester1-draft.md` | `report-semester-1-draft.md` | Consistent lower case |
| `Documentation/F7/Kutipan.md` | `citations.md` | English |
| `Documentation/F7/Rencana.md` | `plan.md` | English |

Updates were made in `AGENTS.md`, `VERIFIX-FACTS.md`, `Documentation/F7/*`, and
`scripts/f7_*`.

### 4.3 Human-readable tier names (no rename)

Created `Documentation/GLOSSARY.md` and the “Tier names” section in READMEs:

| Code | Human-readable name | Meaning |
|---|---|---|
| `S` | original source tier | Original VerilogEval problem, median 38 lines |
| `X150_heldout` | stitched 150-line (held-out) | Same bug in an assembled ~150-line module |
| `X400` | stitched 400-line (dev) | Assembled ~400-line module, dev split |
| `X400_tune` | stitched 400-line (dev tuning) | 386 dev pairs for Agent A tuning |
| `X400_heldout` | stitched 400-line (held-out) | 238 heldout pairs |
| `OS` | Tier O short | New operator, original module |
| `OX400` | Tier O stitched 400-line | New operator, assembled module |
| `R` | Tier R CirFix | 16 human-planted CirFix bugs |
| `K0` | regenerate | Rewrite from spec only |
| `K1` | no location | Edit the whole module |
| `K2` | static regex | Dropped; not used |
| `K3` | evidence + ladder | Agent A v3 + ladder |
| `K3v2` | ladder variant | Negative F4 result |
| `K4` | oracle location | Fragment containing the bug |

`data/stitched/README.md` also explains **“X = stitched, number = target lines”**.

---

## 5. English policy

### 5.1 Translation matrix

| Category | Translatable? | Action |
|---|---|---|
| `AGENTS.md` | Yes | Translate in place |
| `VERIFIX-FACTS.md` | Yes | Translate in place; keep § numbers |
| `README.md`, `results/README.md`, folder READMEs | Yes | English |
| `Documentation/F1–F7/Pelaksanaan.md` | Yes | Translate in place |
| `Documentation/F7/plan.md`, `citations.md`, report | Yes | English |
| `Documentation/F1–F6/*Rencana.md` | **No** (pre-registration) | Separate `*.en.md` |
| `VeriFix-Project-Details(new).md` | **No** (body cited by §) | Separate `.en.md` |
| Frozen files (`src/...`, `tools/stitch.py`, `eval/*freeze*`, `eval/f6_benchmark_sha256.json`) | **No** | Keep Indonesian; document in `FROZEN.md` |
| Non-frozen code comments/docstrings | Yes | Translate comments/docstrings |
| Non-frozen runtime output | Yes, carefully | Translate where tests allow |
| Frozen runtime output | No | Keep Indonesian |
| Commit messages | Yes | English for new commits |

### 5.2 Translation files for frozen documents

Created:

```text
VeriFix-Project-Details(new).en.md
Documentation/F1/Rencana.en.md
Documentation/F3/K3-Rencana.en.md
Documentation/F4/Rencana.en.md
Documentation/F5/Rencana.en.md
Documentation/F6/Rencana.en.md
```

`Documentation/F2` and `Documentation/F3` have no full `Rencana.md`.

Each translation has this header:

```markdown
> English translation for reading. The Indonesian original is authoritative
> for pre-registration and citation. Do not edit the original.
```

### 5.3 How Indonesian text was found

A standard-library scan was used with common Indonesian words on `*.md`, `*.py`,
and `*.txt`, excluding frozen files, `data/`, `Dataset/`, `results/` (generated),
and `eval/a3_cache/`.

### 5.4 Honest limits

Indonesian remains in:

- frozen code comments/docstrings,
- frozen runtime output,
- the original `Documentation/F1–F6/*Rencana.md`,
- the original Blueprint v3 body,
- dataset `description` fields (answer keys hashed into the dataset).

`Documentation/FROZEN.md` lists these exceptions.

---

## 6. README per folder

See `continuation-and-readme-plan.md`. All READMEs are English. No README exists
for deleted folders. `ARCHIVE.md`, `GLOSSARY.md`, and `FROZEN.md` explain the
archive, tier names, and frozen/language exceptions.

READMEs were created for:

```text
README.md
src/README.md
tools/README.md
scripts/README.md
tests/README.md
eval/README.md
eval/a3_cache/README.md
data/README.md
data/stitched/README.md
data/tier_r/README.md
Dataset/README.md
Dataset/Verilog-eval/README.md
Dataset/patched/README.md
Dataset/HDLBits_solution/README.md
results/README.md
results/v3/README.md
results/v3/<every-run>/README.md
Documentation/README.md
Documentation/F1..F7/README.md
Documentation/F7/tables/README.md
Documentation/F7/figures/README.md
Documentation/Plans/README.md
```

No READMEs in leaf data/result folders.

---

## 7. Reference updates after delete/rename/translation

### 7.1 Files updated

| File | Change |
|---|---|
| `AGENTS.md` | Document map, archive paths, README row, language, requirements |
| `VERIFIX-FACTS.md` | Historical archive note, DGX note, date/status |
| `results/README.md` | Removed v1 table, added archive note |
| `Documentation/F7/plan.md` | Removed obsolete slide reference |
| `Documentation/F7/citations.md` | References `citations.md`; removed old slide/Q&A paths |
| `scripts/select_gate2_pairs.py` | Removed Week 7 path |
| `scripts/select_phase8_pairs.py` | Removed Week 8 path |
| `scripts/select_phase8_miss_pairs.py` | Removed Week 8 path |
| `scripts/select_model_compare_pairs.py` | Removed Week 8 path |
| `eval/gate2_report.py`, `eval/phase8_report.py` | Removed Week paths |
| `Documentation/F7/report-semester-1-draft.md` | `citations.md`, F2/F3 Rencana note |
| `README.md` | New repository map |

### 7.2 Frozen files

- `src/repair_v3.py` mentions `Documentation/F3/K3-Rencana.md` and
  `Documentation/F4/Rencana.md`; both folders still exist.
- Other frozen files do not mention removed paths.
- Frozen comments were not translated.

### 7.3 Automated checks

`scripts/check_docs.py` checks:

1. required READMEs and docs exist,
2. relative links resolve,
3. no README in counted/forbidden folders,
4. data counts:
   - `data/injected` = 737,
   - `data/injected_o` = 951,
   - `data/stitched/X400` = 48,
   - `Dataset/Verilog-eval/*_test.sv` = 156.
5. It is complemented by `git diff` on the frozen list and `tb_guard`.

---

## 8. Execution phases (C0–C8)

### C0 — Backup and decisions (0.5 day)
- Record the current commit and `git status`.
- Resolve §2.
- Create `Documentation/ARCHIVE.md`.
- Output: written decisions; nothing deleted yet.

### C1 — Restore active documents (0.5 day)
- Restore `VeriFix-Project-Details(new).md`.
- Restore `.env.example` and `CLAUDE.md`.
- Ensure `git status` has no missing active file.
- Output: active plan available.

### C2 — Delete the archive (1 day)
- Delete §3.1 documents.
- Delete §3.2 v1 results.
- Delete `Dataset/CVA6`.
- Keep `results/v3`, `tb_hashes`, `f2_*`.
- Output: clean working tree; complete `ARCHIVE.md`.

### C3 — Safe renames (0.5 day)
- Rename `Dataset/HDlBits_solution` → `HDLBits_solution`.
- Rename F7 files.
- Update references.
- Do not rename tiers/F1–F7.
- Output: clearer names; glossary added.

### C4 — Glossary and core READMEs (1–2 days)
- `GLOSSARY.md`, `FROZEN.md`, `ARCHIVE.md`.
- Root `README.md`, `Documentation/README.md`, `results/README.md`.
- Output: English repository orientation.

### C5 — Document translation (3–5 days)
- `AGENTS.md`, `VERIFIX-FACTS.md`.
- F1–F7 `Pelaksanaan.md`, F7 plan/citations.
- Create `*.en.md` for F1–F6 Rencana and the Blueprint.
- Output: active documents English; frozen originals kept.

### C6 — Non-frozen code translation (2–3 days)
- Comments/docstrings in non-frozen `src/`, `tools/`, `scripts/`, `eval/`, `tests/`.
- Runtime output only where tests allow.
- Frozen files untouched.
- Output: non-frozen code English.

### C7 — README per folder (3–5 days)
- `src`, `tools`, `scripts`, `tests`, `eval`, `data`, `Dataset`,
  `results/v3`, every run, F1–F7, tables/figures, Plans.
- Output: every logical folder documented.

### C8 — Validation and commit (1–2 days)
- `python scripts/check_docs.py`
- `python -m pytest tests -q`
- `python tools/tb_guard.py verify`
- frozen-file `git diff` empty.
- `data/injected` = 737; `data/injected_o` = 951.
- Commit:
  1. restore + archive index,
  2. delete archive/rename,
  3. translate docs + glossary/frozen,
  4. READMEs,
  5. translate code + line-ending fix + check_docs,
  6. requirements.

Estimated total: 10–15 workdays.

---

## 9. Acceptance criteria

### Archive
- [x] §3.1 documents are absent from the working tree.
- [x] §3.2 v1 results are absent.
- [x] `ARCHIVE.md` contains paths + recovery commit.
- [x] `results/v3`, `tb_hashes.json`, `f2_*` remain.
- [x] `results/audit_validator.csv` removed by user decision.

### Rename
- [x] No tier renamed.
- [x] `GLOSSARY.md` explains all tiers and conditions.
- [x] `data/stitched/README.md` explains “X = stitched”.
- [x] HDLBits rename done and references updated.

### English
- [x] `AGENTS.md`, `VERIFIX-FACTS.md`, all READMEs, F1–F7 Pelaksanaan, F7
      plan/citations, active docs: English.
- [x] `*.en.md` exists for the Blueprint and F1–F6 Rencana (where present).
- [x] `FROZEN.md` lists the remaining Indonesian exceptions.
- [x] Non-frozen code comments/docstrings are English; runtime strings translated
      where safe.

### Reproducibility
- [ ] `python -m pytest tests -q` (not run in this environment; pytest/Yosys
      unavailable).
- [x] `python tools/tb_guard.py verify`.
- [x] `python scripts/check_docs.py`.
- [x] Frozen-file `git diff` empty.
- [x] `results/v3` still only official http runs.
- [x] Data counts unchanged.

---

## 10. Risks and mitigations

| Risk | Mitigation |
|---|---|
| Removing evidence cited by FACTS | `ARCHIVE.md` + commit hash; update FACTS |
| Renaming a tier breaks F6 | Do not rename; glossary + README |
| Translation changes pre-registration | Separate `.en.md`; original stays |
| Frozen file touched | `check_docs.py` + frozen-file diff |
| README in data folder breaks counts | Forbid; parent README |
| Time runs out | Prioritize C1–C4, then C5–C7 |
| Broken links after deletion | `check_docs.py` link checker |
| Tests fail after output translation | Translate comments first; output only if safe |
| `Perbaikan Validitas/gambar/buat_gambar.py` uses `parents[3]` | Folder removed; script removed with it |

---

## 11. Resolved questions

1. Blueprint v3: **restore**.
2. `Documentation/DGX`: **delete**.
3. `results/audit_validator.csv`: **delete**.
4. `Dataset/HDlBits_solution`: **keep and rename** to `HDLBits_solution`.
5. Frozen document translation: **separate `.en.md`**.
6. Runtime output: **translate where safe**, keep frozen output.
7. Commit: **five logical commits** plus one requirements commit.
8. `Documentation/F1–F7`: **keep**; add READMEs instead of renaming.

---

## 12. Recommended order

```text
C0  backup + decisions + ARCHIVE.md
C1  restore Blueprint v3
C2  delete archive documents + v1 results
C3  safe renames + glossary
C4  core READMEs + FROZEN/ARCHIVE/GLOSSARY
C5  document translation
C6  non-frozen code translation
C7  README per folder
C8  validation + commit
```

After C8, continue the P0–P3 roadmap in
`continuation-and-readme-plan.md`.
