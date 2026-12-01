# VeriFix

VeriFix repairs broken Verilog by **locating the bug first**, **editing a small
region**, and **proving the result with a simulator**. The AI is never trusted; the
decision is made by Icarus Verilog plus a separate final judge (fresh stimulus +
Yosys formal equivalence).

## Status

- Active plan: `VeriFix-Project-Details(new).md` (Blueprint v3, Indonesian
  original; English reading copy in `VeriFix-Project-Details(new).en.md`).
- Results: `VERIFIX-FACTS.md` is the only number source. F0–F6 are done; F7 is the
  report/demo phase.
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
| `tests/` | Automated tests (2,900+ cases) |
| `data/` | 737 Tier S pairs, 950 Tier O pairs, stitched Tier X manifests, Tier R |
| `Dataset/` | VerilogEval sources, patched testbenches, HDLBits solutions |
| `Documentation/` | F1–F7 phase records, glossary, archive index, frozen list |
| `results/` | `v3/` official results; historical evidence files |

## Where to read next

- Facts and numbers: `VERIFIX-FACTS.md`
- Tier names (`X400`, `K1`, …): `Documentation/GLOSSARY.md`
- Frozen files and translation exceptions: `Documentation/FROZEN.md`
- Removed archive and recovery: `Documentation/ARCHIVE.md`
- Planning records (cleanup, README, continuation): `Documentation/Plans/`
- Per-folder file index: the `README.md` inside each folder
- Report draft: `Documentation/F7/report-semester-1-draft.md`
- Folder-level rules for AI assistants: `AGENTS.md`

## Language policy

Active documentation, READMEs, and non-frozen code comments are English. The
Indonesian originals of the pre-registration documents and the Blueprint body are
authoritative; English translations are `*.en.md` and are for reading only. Frozen
code keeps its Indonesian comments and user-facing strings.
