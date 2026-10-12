"""Menyesuaikan testbench VerilogEval agar bisa dikompilasi Icarus Verilog.

Masalah: berkas testbench memanggil $dumpvars pada baris ~72, tapi
`wire tb_mismatch` baru dideklarasikan pada baris ~77. Icarus menuntut
variabel dideklarasikan sebelum dipakai. Verilator memaafkan, Icarus tidak.

Perbaikan: blok `initial begin $dumpfile ... $dumpvars ... end` dipindahkan
ke bagian bawah modul, tepat sebelum blok `final begin`.

Berkas asli tidak diubah. Hasil disimpan ke Dataset/patched/.
"""

import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
SRC = ROOT / "Dataset" / "Verilog-eval"
DST = ROOT / "Dataset" / "patched"

# Blok initial yang memuat $dumpfile / $dumpvars.
DUMP_BLOCK = re.compile(
    r"[ \t]*initial[ \t]+begin[ \t\r\n]+"
    r"\$dumpfile\s*\([^;]*;[ \t\r\n]*"
    r"\$dumpvars\s*\([^;]*;[ \t\r\n]*"
    r"end[ \t]*\r?\n?",
    re.DOTALL,
)

FINAL_BLOCK = re.compile(r"^[ \t]*final[ \t]+begin\b", re.MULTILINE)

# Testbench rusak dari upstream: menghubungkan port yang tidak ada di
# RefModule. Contoh Prob099: testbench memakai .Y2/.Y4, tapi prompt &
# ref cuma punya Y1/Y3. Karena testbench bersifat self-comparison
# (ref vs dut), rename port di testbench cukup untuk menyelamatkannya.
PORT_FIX: dict[str, tuple[str, ...]] = {
    "Prob099_m2014_q6c": ("Y2", "Y1", "Y4", "Y3"),
}


def fix_ports(name: str, text: str) -> tuple[str, bool]:
    """Terapkan rename port berpasangan (lama, baru, lama, baru, ...)."""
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
        # Tidak ada blok final — taruh di akhir modul terakhir.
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

    # prompt.txt ikut disalin supaya paket soalnya utuh.
    for p in sorted(SRC.glob("*_prompt.txt")):
        (DST / p.name).write_text(p.read_text(encoding="utf-8", errors="replace"), encoding="utf-8")
    for r in sorted(SRC.glob("*_ref.sv")):
        (DST / r.name).write_text(r.read_text(encoding="utf-8", errors="replace"), encoding="utf-8")

    print(f"ditulis : {done} berkas test.sv")
    print(f"  perlu patch : {done - skipped}")
    print(f"  sudah pas   : {skipped}")
    print(f"tujuan  : {DST}")
    if skipped:
        print("\nPERIKSA manual — berkas yang 'sudah pas' tidak punya pola $dumpvars:")
        for t in tests:
            if not DUMP_BLOCK.search(t.read_text(encoding="utf-8", errors="replace")):
                print(f"  {t.name}")
    sys.exit(0)


if __name__ == "__main__":
    main()