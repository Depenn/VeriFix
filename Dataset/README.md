# Dataset/

Source benchmark material from VerilogEval v2 and HDLBits.

| Folder | Content |
|---|---|
| `Verilog-eval/` | Original VerilogEval files: 156 prompts, 156 references, 156 testbenches, problem index |
| `patched/` | Icarus-compatible copies after `tools/patch_testbench.py` |
| `HDLBits_solution/` | 202 HDLBits reference solutions in 7 topic folders (source material, not used by the pipeline) |

## Important counts

- `Dataset/Verilog-eval/*_test.sv` = 156
- `Dataset/patched/*_test.sv` = 156
- `Dataset/patched/*_ref.sv` = 156

Do not rename these files: `VERIFIX-FACTS.md` §5 and the dataset builders use the
`<problem>_prompt.txt`, `<problem>_ref.sv`, `<problem>_test.sv` convention.

The four VerilogEval “debug” problems (Prob062, Prob123, Prob131, Prob132) put code in
their prompt. They are excluded from F6 and guarded by tests.

The `CVA6/` empty folder was removed on 1 Dec 2026.
