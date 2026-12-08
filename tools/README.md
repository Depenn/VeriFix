# tools/

Dataset builders, generators, and integrity checks.

| File | Function | Status |
|---|---|---|
| `build_dataset.py` | Build 737 Tier S pairs from `_ref.sv`; keep only mutants that compile and fail the testbench | v1; Windows `.exe` paths |
| `build_tier_o.py` | Build 950 Tier O pairs from `src/inject_o.py` | v1; Windows `.exe` paths |
| `build_tier_x.py` | Assemble Tier X modules and run the four checks | active |
| `gate1.py` | v1 GATE 1 check | historical |
| `gen_diff_tb.py` | Generate differential testbench (`RefModule` vs `TopModule`) | active |
| `oracle_check.py` | v1 correct-code vs testbench check | historical |
| `parse_vcd.py` | VCD parser | v1 |
| `patch_testbench.py` | Move `$dumpvars` so Icarus can compile upstream VerilogEval testbenches | v1 |
| `stitch.py` | Module parser and Tier X assembler | active; translated 2026-12-07 |
| `tb_guard.py` | Hash 156 testbenches + 156 references | v1, still used |
| `tier_r_cirfix.py` | Adapt 16 CirFix scenarios into Tier R | v1; Windows `.exe` paths |

## Portability

`agent_c_validator.py` and `final_judge.py` search `PATH` first and fall back to
`C:\msys64\ucrt64\bin`. `build_dataset.py`, `build_tier_o.py`, and
`tier_r_cirfix.py` still use Windows `.exe` paths directly; change them before
rebuilding data on Linux.

## Tier X output

`data/stitched/X<lines>/<pair>/` contains `buggy.sv`, `ref.sv`, `tb.sv`, `spec.txt`,
`meta.json`. `meta.json` is the answer key (`bug_lines`, `fragment`) and must never
enter the prompt except the K4 fragment range.
