# Documentation

This folder holds the active v3 phase records, the report material, and the
navigation files. `VERIFIX-FACTS.md` remains the source of truth for numbers.

## Navigation

| File | Purpose |
|---|---|
| `GLOSSARY.md` | What `S`, `X150`, `X400`, `OX400`, `K0`–`K4` mean |
| `ARCHIVE.md` | Paths removed from the working tree and how to recover them |
| `FROZEN.md` | Historical freeze record and the data contracts that remain protected |

## Phases

Each `F1/` … `F7/` folder contains exactly two top-level Markdown files:

| File | Purpose |
|---|---|
| `Done.md` | What was done: results, decisions, and status |
| `Plan.md` | The pre-registered plan and what is next |

| Folder | Content |
|---|---|
| `F1/` | Zero experiment: plan, results, extension |
| `F2/` | Agent C v3: evidence package, graded score, final judge |
| `F3/` | Agent A v3: localization, heldout, K3 quick test |
| `F4/` | Agent B v3: edit format, guard v2, escalation ladder |
| `F5/` | Benchmark freeze: Tier O, X150, Tier R, F6 sample |
| `F6/` | Main experiment: Core, Tier O, Tier R |
| `F7/` | Report, citations, tables, figures, demo plan |

`F7/tables/` and `F7/figures/` contain generated artifacts, not phase records.
They are produced by `scripts/f7_tables.py` and `scripts/f7_figures.py`; do not
edit them by hand.

## Plan vs Done

- `Plan.md` = the rules committed **before** the run, plus the remaining work. It
  is the pre-registration record, now in English.
- `Done.md` = what was done and what the run found.
- F2 and F3 never had a full pre-registration file; their `Plan.md` reconstructs
  the planned scope from Blueprint v3 and FACTS. This is a documented gap, not
  permission to rewrite history.

## Removed v1 material

`Documentation/Week 1–8/`, the v1 validity audit, the pre-GATE 2 audit, and obsolete
slide/Q&A documents were removed on 1 Dec 2026. See `ARCHIVE.md`.

## Historical freeze

The code freeze was lifted on 2026-12-07. F3/F6 numbers were measured on the
pre-translation code. `FROZEN.md` records what used to be frozen and which data
contracts (hashed answer keys, run records, testbench hashes) must still not be
rewritten.
