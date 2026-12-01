# Dataset/Verilog-eval/

Original VerilogEval v2 material, one folder level:

| Pattern | Count | Meaning |
|---|---|---|
| `<problem>_prompt.txt` | 156 | Natural-language specification |
| `<problem>_ref.sv` | 156 | Correct module `RefModule` |
| `<problem>_test.sv` | 156 | Self-checking testbench |
| `problems.txt`, `problems-temp.txt` | 2 | Problem index files |

`<problem>_test.sv` instantiates `RefModule` and `TopModule`, feeds random stimulus,
and prints `Hint: Output ...` plus `Mismatches: N in M samples`.

These files are the source of truth for Tier S. `Dataset/patched/` is the
Icarus-compatible copy; the original files are not modified.
