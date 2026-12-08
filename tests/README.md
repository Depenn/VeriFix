# tests/

Run with `python -m pytest tests -q`. Tests that need Icarus or Yosys are skipped when
the tool is not on `PATH`.

| File | What it protects |
|---|---|
| `conftest.py` | Adds `src/` to the import path |
| `test_agent_a_v3.py` | Agent A v3 API and fragment behaviour |
| `test_cli_sandbox.py` | Denied-tool sandbox and timeout behaviour |
| `test_edit_format.py` | EDIT parsing and guard v2 |
| `test_final_judge.py` | Formal judge, fresh stimulus, evidence, graded score |
| `test_fixer.py` | v1 line guard and prompt |
| `test_gate2.py` | GATE 2 manifest, resume, Wilson interval |
| `test_http_backend.py` | HTTP backend, seed, usage, timeout, no hidden retries |
| `test_inject_operators.py` | 12 v1 mutation operators |
| `test_localizer.py` | Agent A v1 rules |
| `test_official_run.py` | `results/v3` only accepts `http` |
| `test_orchestrator.py` | Loop, rollback, hard limits |
| `test_phase8.py` | Phase-8 manifest rules |
| `test_repair_v3.py` | K0/K1/K4 loop, cache, timeout, compile feedback |
| `test_spec_no_leak.py` | Original spec, no bug description |
| `test_tb_guard.py` | Testbench/reference hashes |
| `test_tier_o.py` | Tier O/R, answer-key edits, no leakage |
| `test_v3_no_leak.py` | Reference code, operator, and `bug_line` never enter the prompt |
| `test_validator_verdict.py` | PASS only on `Mismatches: 0 in N samples` |

The historical test count was 2,917 on the laptop and 2,918 on DGX. After the
2026-12-07 restructure the freeze test was removed; the current checkout has 2,869
passing, 10 skipped, and 0 failures. The archive check is skipped when the archived
result folders are absent (see `VERIFIX-FACTS.md` §5).
