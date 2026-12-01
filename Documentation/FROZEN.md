# Frozen Files and Translation Exceptions

> Status: active. Read this before editing code or translating documents.

## 1. Why files are frozen

The F3 and F6 numbers depend on exact code and exact benchmark artefacts. Changing
a frozen file invalidates those numbers. `tests/test_agent_a_v3.py` fails if
`src/agent_a_v3.py` or `tools/stitch.py` differs from the recorded freeze.

## 2. Frozen code

Do not edit these files, including comments and docstrings:

| File | Frozen at |
|---|---|
| `src/agent_a_v3.py` | `50072b9` |
| `eval/agent_a_v3_freeze.json` | `50072b9` |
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

Changing any of them invalidates F3/F6. If a change is unavoidable, record it,
re-run the affected experiments, and update `VERIFIX-FACTS.md`.

## 3. Pre-registration documents

The content of these documents was committed **before** the run and is cited by
commit hash. Do not edit the Indonesian originals:

- `Documentation/F1/Rencana.md`
- `Documentation/F1/Perluasan-Rencana.md`
- `Documentation/F4/Rencana.md`
- `Documentation/F5/Rencana.md`
- `Documentation/F6/Rencana.md`
- `Documentation/F3/K3-Rencana.md`

`Documentation/F2` and `Documentation/F3` have no full `Rencana.md`; this is a
known documentation gap, not a licence to rewrite history.

The body of the active Blueprint (`VeriFix-Project-Details(new).md`) is also cited
by section. Do not edit its body; add notes at the top only if a status label is
needed.

## 4. Translation exceptions

The repository is being converted to English for readability, but the following
must stay in Indonesian:

1. **Frozen code** listed in §2 — comments, docstrings, and user-facing strings.
2. **Pre-registration documents** listed in §3 — the Indonesian originals are the
   authoritative record. English translations are provided as `*.en.md` files.
3. **The Blueprint body** — the Indonesian original is authoritative. An English
   translation is provided as `VeriFix-Project-Details(new).en.md`.
4. **Dataset JSON `description` fields** — these are answer keys produced by the
   injector and are hashed; do not translate them.
5. **Frozen result files** — `results/v3/**/fix_*.json` and `run_*.json` contain
   the prompts and replies used in the run; do not rewrite them.

Everything else (active docs, READMEs, non-frozen code comments) should be English.

## 5. Line endings

`data/injected/*.json` and `Dataset/patched/*.sv` are checked out with CRLF because
the hashes in `eval/f6_benchmark_sha256.json` and `results/tb_hashes.json` were
recorded on a Windows checkout. Git stores LF; `.gitattributes` applies CRLF on
checkout. `data/injected_o/`, `data/stitched/`, and `data/tier_r/` stay LF.

## 6. Checks

```bash
python -m pytest tests -q
git diff 2034914 -- src/agent_a_v3.py src/agent_b_v3.py src/agent_b_fixer.py \
  src/repair_v3.py src/edit_format.py src/agent_c_validator.py src/orchestrator.py \
  src/spec.py src/final_judge.py tools/stitch.py
python tools/tb_guard.py verify
```

The `git diff` output must be empty. If it is not, F3/F6 numbers no longer apply.
