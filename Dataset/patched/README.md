# Dataset/patched/

Icarus-compatible copies of the VerilogEval files.

`tools/patch_testbench.py` moves the `$dumpvars` block so Icarus sees declarations
before use, and fixes one upstream port mismatch (`Prob099`). All 156 problems have
`_prompt.txt`, `_ref.sv`, and `_test.sv`.

The dataset builder, Agent C, and `tb_guard` use these files. `results/tb_hashes.json`
contains 312 hashes: 156 testbenches + 156 references.

These files are checked out with CRLF because `results/tb_hashes.json` was recorded
on a Windows checkout. Git stores LF and `.gitattributes` applies CRLF on checkout.

Do not edit these files. They are the benchmark’s fixed oracle; changing one
invalidates the F3/F6 numbers.
