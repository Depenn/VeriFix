# Archive Index

> Status: index of removed archive material.
> The files listed here are no longer in the working tree. They remain in git
> history and can be recovered with `git show <commit>:<path>`.

## Why this file exists

The project keeps only the active v3 plan, active phase records, benchmark
inputs, and official v3 results in the working tree. Version 1 (v1) documents,
v1 result folders, and obsolete presentation material were removed to keep the
repository navigable.

Removing them does **not** change any number in `VERIFIX-FACTS.md`. It does mean
that old “Cara cek” commands that pointed at deleted v1 folders can only be run
against the archived commit.

## Last commit containing the archive

`c0530b4` — the last commit before the cleanup. Use:

```bash
git show c0530b4:Documentation/Week\ 1/Pelaksanaan.md
git ls-tree -r --name-only c0530b4 results/gate2
```

## Removed documents

| Path | Reason |
|---|---|
| `Documentation/Week 1/` … `Documentation/Week 8/` | v1 phase records (archive) |
| `Documentation/Perbaikan Validitas/` | v1 validity audit (archive) |
| `Documentation/Audit Pra-GATE 2/` | v1 pre-GATE audit (archive) |
| `Documentation/DGX/` | DGX setup notes removed by user decision |
| `Documentation/Plans/` | Repository cleanup/continuation plans removed by user decision (2026-12-07) |
| `Documentation/Presentasi-Poin.md` | marked obsolete (USANG) |
| `Documentation/QA-Dospem.md` | marked obsolete (USANG) |
| `NotebookLMRangkumPaper.md` | AI paper summary; HDL-FixBench claim invalid |
| `VeriFix-Project-Details(old).md` | v2 blueprint, superseded |
| `VeriFix-Project-Details(new).md`, `.en.md` | Blueprint v3 merged into `README.md` on 2026-12-07 |

## Removed v1 results

| Path | Reason |
|---|---|
| `results/gate2*` | v1 GATE 2, not leak-proof |
| `results/phase8/` | v1 phase 8, paused and contaminated |
| `results/verify_*` | v1 small verification runs |
| `results/e2e_specfix/` | v1 end-to-end sample |
| `results/leak_ablation/` | v1 leak ablation sample |
| `results/sandbox_smoke/` | v1 CLI sandbox smoke test |
| `results/or_free/` | v1 free-model comparison |
| `results/compare_cli/`, `results/compare_http/` | v1 backend comparison |
| `results/dgx*` | DGX model-selection runs |
| `results/f1_smoke/` | pre-F1 smoke test |
| `results/audit_validator.csv` | v1 validator audit output |
| `results/fix_*.json`, `results/orch_*.json` | v1 runs without `--out` |

## Removed empty or obsolete data

| Path | Reason |
|---|---|
| `Dataset/CVA6/` | empty directories, never used |
| `tools/dgx/` | DGX helper scripts, removed with DGX setup |

## Kept despite being old

- `results/tb_hashes.json` — used by `tools/tb_guard.py`.
- `results/f2_judge_selfcheck.json` — F2 evidence for the final judge.
- `results/f2_evidence_check.json` — F2 evidence package check.
- `Dataset/HDLBits_solution/` — HDLBits reference solutions (renamed from
  `HDlBits_solution`).

## Recovery policy

If an old path is needed for an audit:

1. Find it in `c0530b4` with `git show c0530b4:<path>`.
2. Copy it to a temporary folder, not back into the working tree.
3. Do not mix v1 results with `results/v3/`.
