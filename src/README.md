# src/

Pipeline code. Files marked **frozen** must not be edited; see
`Documentation/FROZEN.md`.

| File | Function | Status |
|---|---|---|
| `agent_a_localizer.py` | Agent A v1: regex + `begin/end`, up to 10 suspect lines | v1 comparator; rules frozen 2 Nov |
| `agent_a_v3.py` | Agent A v3: fragments, cones, Ochiai + distance | **frozen 50072b9** |
| `agent_b_fixer.py` | v1 model client (HTTP/CLI), full-module prompt, line guard | **frozen 2034914** |
| `agent_b_v3.py` | Agent B v3 prompt + client (EDIT, K0/K1/K3/K4) | **frozen 2034914** |
| `agent_c_validator.py` | Agent C: Icarus compile/sim, PASS/FAIL, feedback, graded score | **frozen 2034914** |
| `edit_format.py` | EDIT parser and guard v2 | **frozen 2034914** |
| `evidence.py` | VCD evidence package; not yet used in the prompt | active |
| `final_judge.py` | Fresh stimulus + Yosys formal judge | **frozen 2034914** |
| `inject.py` | 12 v1 mutation operators; builds Tier S pairs | rules frozen; changing it changes the dataset |
| `inject_o.py` | 6 Tier O mutation operators | rules frozen; changing it changes Tier O |
| `official_run.py` | Rejects non-`http` runs under `results/v3/` | active |
| `orchestrator.py` | v1 loop, rollback score, attempt summary | **frozen 2034914** |
| `repair_v3.py` | v3 loop, K3 ladder, budget, hash checks | **frozen 2034914** |
| `spec.py` | Reads the original VerilogEval spec, no fallback | **frozen 2034914** |

## Data flow

```
buggy code + testbench + reference
        │
        ▼
Agent C baseline ──► simulation log
        │
        ▼
Agent A (v3) ──► ranked fragments
        │
        ▼
Agent B (HTTP) ──► EDIT blocks
        │
        ▼
guard v2 ──► candidate ──► Agent C ──► PASS/FAIL
                                  │
                                  └─► rollback / accept / repeat
        │
        ▼
final judge (fresh stimulus + Yosys) ──► correct / false pass
```

Only `http` is used for official v3 numbers. Agent B never sees the reference code,
the testbench source, `bug_line`, the operator, or the bug description.
