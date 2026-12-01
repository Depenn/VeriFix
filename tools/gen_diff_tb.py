"""Differential testbench for stitched Tier X modules (Blueprint v3 §5.2 item 4).

`RefModule` vs `TopModule` with seeded random stimulus. The output format is the
same as VerilogEval (`Hint: Output '...' has N mismatches. First mismatch occurred
at time T.` and `Mismatches: N in M samples`), so Agent C needs no changes.

Stimulus:
- data inputs are randomised on every posedge of `clk` (or every 10 ps when there is no clk);
- reset is active for the first 2 cycles, then active with probability 1/16 per cycle,
  so an FSM is not held in reset but still gets reset once in a while;
- comparison on posedge and negedge, like VerilogEval. An X in the reference
  matches anything; an X in the DUT only matches X.
"""

from __future__ import annotations

from typing import Dict, List

from tools.stitch import Port, Stitched

DEFAULT_CYCLES = 400


def _rand_expr(width: int) -> str:
    words = (width + 31) // 32
    parts = ", ".join("$random(sd)" for _ in range(words))
    return f"{{{parts}}}" if words > 1 else "$random(sd)"


def _rng(p: Port) -> str:
    return f"{p.range_text} " if p.range_text else ""


def gen_tb(st: Stitched, seed: int, cycles: int = DEFAULT_CYCLES) -> str:
    ins: List[Port] = st.top_inputs
    outs: List[Port] = st.top_outputs
    resets: Dict[str, int] = st.resets
    L = ["`timescale 1 ps/1 ps", "", "module tb();", ""]
    L.append("  reg clk = 0;")
    if st.has_clk:
        L.append("  initial forever #5 clk = ~clk;")
    else:
        L.append("  initial forever #5 clk = ~clk;  // hanya penanda waktu sampel; DUT tidak memakai clk")
    L.append(f"  integer sd = {int(seed)};")
    for p in ins:
        L.append(f"  reg {_rng(p)}{p.name};")
    for p in outs:
        L.append(f"  wire {_rng(p)}{p.name}_ref;")
        L.append(f"  wire {_rng(p)}{p.name}_dut;")
    L.append("")

    def conns(suffix: str) -> str:
        cs = [".clk(clk)"] if st.has_clk else []
        cs += [f".{p.name}({p.name})" for p in ins]
        cs += [f".{p.name}({p.name}{suffix})" for p in outs]
        return ", ".join(cs)

    L.append(f"  RefModule good1 ({conns('_ref')});")
    L.append(f"  TopModule top_module1 ({conns('_dut')});")
    L.append("")

    # Stimulus
    L.append("  initial begin")
    for p in ins:
        if p.name in resets:
            L.append(f"    {p.name} = 1'b{resets[p.name]};")
        else:
            L.append(f"    {p.name} = {_rand_expr(p.width or 32)};")
    L.append("    repeat (2) @(posedge clk);")
    L.append(f"    repeat ({int(cycles)}) @(posedge clk) begin")
    for p in ins:
        if p.name in resets:
            act = resets[p.name]
            L.append(f"      {p.name} <= (($random(sd) & 15) == 0) ? 1'b{act} : 1'b{1 - act};")
        else:
            L.append(f"      {p.name} <= {_rand_expr(p.width or 32)};")
    L.append("    end")
    L.append("    #1 $finish;")
    L.append("  end")
    L.append("")

    # Comparison
    L.append("  integer clocks = 0, errors = 0, errortime = 0;")
    for p in outs:
        L.append(f"  integer err_{p.name} = 0, et_{p.name} = 0;")
    L.append("  reg bad;")
    L.append("  always @(posedge clk, negedge clk) begin")
    L.append("    clocks = clocks + 1;")
    L.append("    bad = 0;")
    for p in outs:
        r, d = f"{p.name}_ref", f"{p.name}_dut"
        L.append(f"    if ({r} !== ({r} ^ {d} ^ {r})) begin")
        L.append(f"      if (err_{p.name} == 0) et_{p.name} = $time;")
        L.append(f"      err_{p.name} = err_{p.name} + 1;")
        L.append("      bad = 1;")
        L.append("    end")
    L.append("    if (bad) begin")
    L.append("      if (errors == 0) errortime = $time;")
    L.append("      errors = errors + 1;")
    L.append("    end")
    L.append("  end")
    L.append("")
    # Only wrong outputs are printed: Agent C forwards at most 10 hint lines,
    # and a stitched module has dozens of outputs.
    L.append("  final begin")
    for p in outs:
        L.append(f"    if (err_{p.name}) $display(\"Hint: Output '%s' has %0d mismatches. First mismatch occurred at time %0d.\", \"{p.name}\", err_{p.name}, et_{p.name});")
    L.append("    $display(\"Hint: Total mismatched samples is %1d out of %1d samples\\n\", errors, clocks);")
    L.append("    $display(\"Simulation finished at %0d ps\", $time);")
    L.append("    $display(\"Mismatches: %1d in %1d samples\", errors, clocks);")
    L.append("  end")
    L.append("")
    L.append("  initial begin")
    L.append("    #1000000")
    L.append("    $display(\"TIMEOUT\");")
    L.append("    $finish();")
    L.append("  end")
    L.append("")
    L.append("endmodule")
    return "\n".join(L) + "\n"
