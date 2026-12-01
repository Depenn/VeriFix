"""Check whether the oracle (testbench) can really distinguish
correct code from bug-injected code.

For each problem:
  1. build the DUT from _ref.sv  -> must PASS
  2. inject an 'invert logic' mutation -> must FAIL

Mutation used: wrap the right-hand side of the first `assign` in `~()`.
It only works for combinational problems, so the problem list below is chosen by hand.
"""

import re
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
ICARUS = Path(r"C:\msys64\ucrt64\bin")
DATA = ROOT / "Dataset" / "patched"
WORK = ROOT / "work" / "oracle"

# Combinational problems (gates, adder, mux, reduction) - safe for the inversion mutation.
PROBLEMS = [
    "Prob005_notgate",
    "Prob011_norgate",
    "Prob012_xnorgate",
    "Prob014_andgate",
    "Prob017_mux2to1v",
    "Prob022_mux2to1",
    "Prob024_hadd",
    "Prob025_reduction",
    "Prob027_fadd",
    "Prob090_circuit1",
]

ASSIGN = re.compile(r"(\bassign\b\s+\w+\s*=\s*)(.+?)(;)", re.DOTALL)


def invert(text: str) -> tuple[str, bool]:
    m = ASSIGN.search(text)
    if not m:
        return text, False
    return text[: m.start(2)] + f"~({m.group(2).strip()})" + text[m.end(2) :], True


def run_sim(ref: Path, dut_src: str, test: Path, tag: str) -> tuple[str, int]:
    out = WORK / tag
    out.mkdir(parents=True, exist_ok=True)
    dut = out / "dut.v"
    exe = out / "sim.vvp"
    dut.write_text(dut_src, encoding="utf-8")
    if exe.exists():
        exe.unlink()

    c = subprocess.run(
        [str(ICARUS / "iverilog.exe"), "-g2012", "-o", str(exe), str(ref), str(dut), str(test)],
        capture_output=True, text=True,
    )
    if c.returncode != 0 or not exe.exists():
        return "COMPILE_FAIL", -1

    r = subprocess.run([str(ICARUS / "vvp.exe"), str(exe)], capture_output=True, text=True, cwd=str(out))
    m = re.search(r"Mismatches:\s*(\d+)\s+in\s+(\d+)", r.stdout)
    return ("PASS" if m and int(m.group(1)) == 0 else "FAIL"), (int(m.group(2)) if m else -1)


def main() -> None:
    print(f"{'soal':<24}{'ref':<14}{'disuntik':<14}kesimpulan")
    print("-" * 66)
    ok = bad = 0

    for p in PROBLEMS:
        ref, test = DATA / f"{p}_ref.sv", DATA / f"{p}_test.sv"
        if not ref.exists() or not test.exists():
            print(f"{p:<24}{'-':<14}{'-':<14}berkas tidak ada")
            bad += 1
            continue

        base = re.sub(r"\bmodule\s+RefModule\b", "module TopModule",
                      ref.read_text(encoding="utf-8", errors="replace"))
        mut, did = invert(base)

        v_base, n_base = run_sim(ref, base, test, f"{p}__base")
        v_mut, _ = run_sim(ref, mut, test, f"{p}__mut") if did else ("NO_MUT", -1)

        good = (v_base == "PASS" and v_mut == "FAIL")
        ok, bad = ok + good, bad + (not good)
        print(f"{p:<24}{v_base:<14}{v_mut:<14}{'OK' if good else 'PERIKSA'}  (n={n_base})")

    print("-" * 66)
    print(f"lolos {ok}/{len(PROBLEMS)}, perlu diperiksa {bad}")
    sys.exit(0 if bad == 0 else 1)


if __name__ == "__main__":
    main()