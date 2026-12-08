"""GATE 1 — verify that Icarus can run the VerilogEval testbenches.

Steps:
  1. Copy _ref.sv, rename module RefModule -> TopModule (the candidate).
  2. Compile it together with _test.sv using iverilog.
  3. Run vvp, read the mismatch count.
  MUST produce mismatch = 0.
"""

import re
import subprocess
import sys
from pathlib import Path

ICARUS = Path(r"C:\msys64\ucrt64\bin")
ROOT = Path(__file__).resolve().parent.parent
DATASET = ROOT / "Dataset" / "patched"
WORK = ROOT / "work"

PROBLEM = sys.argv[1] if len(sys.argv) > 1 else "Prob012_xnorgate"


def build(problem: str) -> tuple[bool, str]:
    ref = DATASET / f"{problem}_ref.sv"
    test = DATASET / f"{problem}_test.sv"
    if not ref.exists() or not test.exists():
        return False, f"problem files not found: {ref.name} / {test.name}"

    out_dir = WORK / problem
    out_dir.mkdir(parents=True, exist_ok=True)

    # ref -> candidate. The module in the answer file is named RefModule.
    src = ref.read_text(encoding="utf-8", errors="replace")
    src = re.sub(r"\bmodule\s+RefModule\b", "module TopModule", src)
    dut = out_dir / "dut.v"
    dut.write_text(src, encoding="utf-8")

    exe = out_dir / "sim.vvp"
    comp = subprocess.run(
        [
            str(ICARUS / "iverilog.exe"),
            "-g2012",
            "-o",
            str(exe),
            str(ref),
            str(dut),
            str(test),
        ],
        capture_output=True,
        text=True,
    )
    if comp.returncode != 0 or not exe.exists():
        return False, "COMPILE FAILED\n" + comp.stdout + comp.stderr

    run = subprocess.run(
        [str(ICARUS / "vvp.exe"), str(exe)],
        capture_output=True,
        text=True,
        cwd=str(out_dir),
    )
    return True, run.stdout + run.stderr


def main() -> None:
    ok, output = build(PROBLEM)
    print(f"=== GATE 1 · {PROBLEM} ===")
    print(output.strip())
    print("=" * 50)

    vcd = WORK / PROBLEM / "wave.vcd"
    print(f"VCD created   : {'YES' if vcd.exists() else 'NO'}")

    m = re.search(r"Mismatches:\s*(\d+)\s+in\s+(\d+)", output)
    if not m:
        print("RESULT: FAIL — the line 'Mismatches:' was not found in the output")
        sys.exit(1)

    bad, total = int(m.group(1)), int(m.group(2))
    if bad == 0 and total > 0:
        print(f"RESULT: PASS — {total} samples, 0 mismatches")
        sys.exit(0)
    print(f"RESULT: FAIL — {bad} mismatches out of {total} samples")
    sys.exit(1)


if __name__ == "__main__":
    main()