"""Adapt the VerilogEval testbenches so that Icarus Verilog can compile them.

Problem: the testbench file calls $dumpvars around line ~72, but
`wire tb_mismatch` is only declared around line ~77. Icarus requires
variables to be declared before use. Verilator forgives this, Icarus does not.

Fix: the `initial begin $dumpfile ... $dumpvars ... end` block is moved
to the bottom of the module, just before the `final begin` block.

The original files are not modified. Results are written to Dataset/patched/.
"""

import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
SRC = ROOT / "Dataset" / "Verilog-eval"
DST = ROOT / "Dataset" / "patched"

# initial block that contains $dumpfile / $dumpvars.
DUMP_BLOCK = re.compile(
    r"[ \t]*initial[ \t]+begin[ \t\r\n]+"
    r"\$dumpfile\s*\([^;]*;[ \t\r\n]*"
    r"\$dumpvars\s*\([^;]*;[ \t\r\n]*"
    r"end[ \t]*\r?\n?",
    re.DOTALL,
)

FINAL_BLOCK = re.compile(r"^[ \t]*final[ \t]+begin\b", re.MULTILINE)

# Upstream testbench bug: it connects ports RefModule does not have (Prob099:
# .Y2/.Y4 vs Y1/Y3). Renaming them is enough since the tb compares ref vs dut.
PORT_FIX: dict[str, tuple[str, ...]] = {
    "Prob099_m2014_q6c": ("Y2", "Y1", "Y4", "Y3"),
}


def fix_ports(name: str, text: str) -> tuple[str, bool]:
    """Apply paired port renames (old, new, old, new, ...)."""
    rules = PORT_FIX.get(name)
    if not rules:
        return text, False
    out = text
    for old, new in zip(rules[0::2], rules[1::2]):
        out = out.replace(old, new)
    return out, out != text


def patch(text: str) -> tuple[str, bool]:
    m = DUMP_BLOCK.search(text)
    if not m:
        return text, False
    block = m.group(0)
    stripped = text[: m.start()] + text[m.end() :]

    f = FINAL_BLOCK.search(stripped)
    if not f:
        # No final block - put it at the end of the last module.
        return stripped + "\n" + block, True

    at = f.start()
    return stripped[:at] + block + "\n" + stripped[at:], True


def main() -> None:
    DST.mkdir(parents=True, exist_ok=True)
    tests = sorted(SRC.glob("*_test.sv"))
    done = skipped = 0

    for t in tests:
        text = t.read_text(encoding="utf-8", errors="replace")
        new, changed = patch(text)
        new, port_fixed = fix_ports(t.stem.removesuffix("_test"), new)
        (DST / t.name).write_text(new, encoding="utf-8")
        done += 1
        if port_fixed:
            print(f"  PORT FIX: {t.name}  -> {PORT_FIX[t.stem.removesuffix('_test')]}")
        if not changed:
            skipped += 1

    # prompt.txt is copied too so the problem package stays complete.
    for p in sorted(SRC.glob("*_prompt.txt")):
        (DST / p.name).write_text(p.read_text(encoding="utf-8", errors="replace"), encoding="utf-8")
    for r in sorted(SRC.glob("*_ref.sv")):
        (DST / r.name).write_text(r.read_text(encoding="utf-8", errors="replace"), encoding="utf-8")

    print(f"ditulis : {done} berkas test.sv")
    print(f"  perlu patch : {done - skipped}")
    print(f"  sudah pas   : {skipped}")
    print(f"tujuan  : {DST}")
    if skipped:
        print("\nCHECK manually — files that are 'already patched' have no $dumpvars pattern:")
        for t in tests:
            if not DUMP_BLOCK.search(t.read_text(encoding="utf-8", errors="replace")):
                print(f"  {t.name}")
    sys.exit(0)


if __name__ == "__main__":
    main()