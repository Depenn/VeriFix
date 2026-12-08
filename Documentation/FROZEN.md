# Frozen Files — Historical Record

> **Status: historical.** All files were unfrozen on **2026-12-07**. There are no
> editing restrictions. This file records what used to be frozen and why, so the
> old F3/F6 numbers can still be interpreted.
>
> The code was translated to English on 2026-12-07. The F3/F6 numbers in
> `VERIFIX-FACTS.md` were measured on the pre-translation code; they are historical
> results, not a description of the current source tree.

## 1. Why files were frozen

The F3 and F6 numbers depended on exact code and exact benchmark artefacts.
Changing a frozen file invalidated those numbers. `tests/test_agent_a_v3.py` used
to fail if `src/agent_a_v3.py` or `tools/stitch.py` differed from the recorded
freeze.

## 2. Formerly frozen code

These files were frozen by commit until 2026-12-07. The commit column is
historical; the current files are active and may be edited.

| File | Frozen at |
|---|---|
| `src/agent_a_v3.py` | `50072b9` |
| `eval/agent_a_v3_freeze.json` | `50072b9`; SHA-256 re-freeze 2026-12-07, lifted the same day |
| `src/agent_b_v3.py` | `2034914` |
| `src/agent_b_fixer.py` | `2034914` |
| `src/repair_v3.py` | `2034914` |
| `src/edit_format.py` | `2034914` |
| `src/agent_c_validator.py` | `2034914` |
| `src/orchestrator.py` | `2034914` |
| `src/spec.py` | `2034914` |
| `src/final_judge.py` | `2034914` |
| `tools/stitch.py` | `50072b9` |
| `eval/f6_benchmark_sha256.json` | `cea96fc` / `10ab8c0` |

## 3. Formerly frozen pre-registration documents

The content of these documents was committed **before** the run and was cited by
commit hash. They are now consolidated into each phase's `Plan.md`; the old file
names are kept in git history.

- `Documentation/F1/Rencana.md` and `Perluasan-Rencana.md` → `Documentation/F1/Plan.md`
- `Documentation/F3/K3-Rencana.md` → `Documentation/F3/Plan.md`
- `Documentation/F4/Rencana.md` → `Documentation/F4/Plan.md`
- `Documentation/F5/Rencana.md` → `Documentation/F5/Plan.md`
- `Documentation/F6/Rencana.md` → `Documentation/F6/Plan.md`

`Documentation/F2` and `Documentation/F3` never had a full `Rencana.md`; their
plans are reconstructed in `Plan.md` from Blueprint v3 and FACTS.

## 4. Data contracts that remain protected

Unfreezing the code did **not** change the benchmark data:

1. **Dataset JSON `description` and `detail` fields** — answer keys produced by the
   injector and hashed in `eval/f6_benchmark_sha256.json`; do not translate or
   rewrite them.
2. **Frozen result files** — `results/v3/**/fix_*.json` and `run_*.json` contain
   the prompts and replies used in the run; do not rewrite them. Old `judge*.json`
   files use the historical verdict labels `SETARA`/`BEDA`/`TAK-TAHU`; current code
   normalizes them to `EQUIVALENT`/`DIFFERENT`/`UNKNOWN` on read. The old
   `results/f2_judge_selfcheck.json` also keeps the keys `setara`/`tak_tahu`; the
   current script writes `equivalent`/`unknown`. Old report JSONs such as
   `results/v3/f4_ladder/f4_report.json` keep the historical labels too.
3. **Testbench and reference hashes** — `results/tb_hashes.json` is checked by
   `tools/tb_guard.py verify`.

## 5. Line endings

`data/injected/*.json` and `Dataset/patched/*.sv` are checked out with CRLF because
the hashes in `eval/f6_benchmark_sha256.json` and `results/tb_hashes.json` were
recorded on a Windows checkout. Git stores LF; `.gitattributes` applies CRLF on
checkout. `data/injected_o/`, `data/stitched/`, and `data/tier_r/` stay LF.

## 6. Checks

```bash
python -m pytest tests -q
python tools/tb_guard.py verify
```

`tools/tb_guard.py verify` must still report that all testbench hashes match. The
old SHA-256 freeze check in `tests/test_agent_a_v3.py` was removed when the files
were unfrozen.
