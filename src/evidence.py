"""Agent C v3 evidence pack (Blueprint v3 §4.1 item 1).

From the existing testbench log and VCD (VerilogEval dumps only the `tb` scope,
depth 1: inputs, `<out>_ref`, `<out>_dut`):
- wrong outputs: number of mismatches and time of the first mismatch (from `Hint:`);
- table of up to `WINDOW` samples around the first mismatch: input values, the
  expected values, and the actual values for the wrong outputs.

Values are read exactly BEFORE the clock edge at which the testbench compares
(time t-1), because the comparison happens before the nonblocking update at
time t.

Prohibition: internal signals of the reference module must not enter the
evidence. Therefore only variables in the `tb` scope are read, and `<out>_ref`
only for wrong outputs (expected value, the same one the testbench sees).
Not used in the F1 prompt (F1 rules were already written before the run).
"""

from __future__ import annotations

import bisect
import re
from pathlib import Path
from typing import Dict, List, Optional

WINDOW = 8
HINT = re.compile(r"Hint: Output '([^']+)' has (\d+) mismatches\. First mismatch occurred at time (\d+)\.")
SUMMARY = re.compile(r"^Mismatches:\s*(\d+)\s+in\s+(\d+)\s+samples", re.M)
SKIP = {"clk", "tb_mismatch", "tb_match", "wavedrom_enable", "wavedrom_title"}


def read_tb_vcd(path: Path) -> Dict[str, List[tuple]]:
    """{name: [(time, value)]} for variables declared directly in the `tb` scope."""
    vars_, changes = {}, {}
    scope: List[str] = []
    t = 0
    for line in Path(path).read_text(errors="ignore").splitlines():
        s = line.strip()
        if not s:
            continue
        if s.startswith("$scope"):
            scope.append(s.split()[2])
            continue
        if s.startswith("$upscope"):
            scope.pop()
            continue
        if s.startswith("$var"):
            parts = s.split()
            vid, name = parts[3], parts[4]
            if scope == ["tb"] or (len(scope) >= 1 and scope[-1] in ("stim1",) and name == "clk"):
                vars_.setdefault(vid, name)
            continue
        if s.startswith("#"):
            t = int(s[1:])
            continue
        if s[0] in "bB":
            val, vid = s[1:].split()
        elif s[0] in "01xzXZ":
            val, vid = s[0], s[1:]
        else:
            continue
        if vid in vars_:
            changes.setdefault(vars_[vid], []).append((t, val))
    return changes


def _value_at(series: List[tuple], t: int) -> Optional[str]:
    times = [x[0] for x in series]
    k = bisect.bisect_right(times, t) - 1
    return series[k][1] if k >= 0 else None


def fmt(bits: Optional[str]) -> str:
    if bits is None:
        return "?"
    b = bits.lower()
    if len(b) == 1:
        return b
    if set(b) <= {"0", "1"}:
        return f"'h{int(b, 2):x}"
    return f"'b{b}"


def build_evidence(sim_log: str, vcd_path: Optional[Path], window: int = WINDOW) -> dict:
    fails = [{"output": m.group(1), "mismatches": int(m.group(2)), "first_time": int(m.group(3))} for m in HINT.finditer(sim_log)]
    sm = SUMMARY.search(sim_log)
    ev = {"mismatches": int(sm.group(1)) if sm else None, "samples": int(sm.group(2)) if sm else None,
          "failing_outputs": fails, "table": [], "columns": {}}
    if not fails or vcd_path is None or not Path(vcd_path).exists():
        return ev
    ch = read_tb_vcd(Path(vcd_path))
    clk = ch.get("clk", [])
    t0 = min(f["first_time"] for f in fails)
    edges = sorted({t for t, _ in clk})
    if not edges:
        return ev
    k0 = bisect.bisect_left(edges, t0)
    lo = max(0, k0 - window // 2)
    times = edges[lo:lo + window]
    outs = [f["output"] for f in fails]
    inputs = sorted(n for n in ch if n not in SKIP and not n.endswith("_ref") and not n.endswith("_dut"))
    ev["columns"] = {"inputs": inputs, "outputs": outs}
    for t in times:
        row = {"time": t, "first_mismatch": t == t0,
               "inputs": {n: fmt(_value_at(ch[n], t - 1)) for n in inputs},
               "expected": {o: fmt(_value_at(ch.get(f"{o}_ref", []), t - 1)) for o in outs},
               "actual": {o: fmt(_value_at(ch.get(f"{o}_dut", []), t - 1)) for o in outs}}
        ev["table"].append(row)
    return ev


def render_evidence(ev: dict, max_inputs: int = 12) -> str:
    """Compact text for the prompt (used from F3/F4 onward, not F1)."""
    lines = [f"Mismatches: {ev['mismatches']} in {ev['samples']} samples"]
    for f in ev["failing_outputs"][:10]:
        lines.append(f"Output '{f['output']}': {f['mismatches']} mismatches, first at time {f['first_time']}")
    if ev["table"]:
        ins = ev["columns"]["inputs"][:max_inputs]
        outs = ev["columns"]["outputs"][:4]
        head = ["time"] + ins + [f"{o} expected" for o in outs] + [f"{o} actual" for o in outs]
        lines.append("| " + " | ".join(head) + " |")
        lines.append("|" + "---|" * len(head))
        for r in ev["table"]:
            cells = [str(r["time"]) + (" <- first mismatch" if r["first_mismatch"] else "")]
            cells += [r["inputs"][n] for n in ins] + [r["expected"][o] for o in outs] + [r["actual"][o] for o in outs]
            lines.append("| " + " | ".join(cells) + " |")
    return "\n".join(lines)
