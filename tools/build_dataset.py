"""Membangun dataset pasangan bug/fix yang sudah divalidasi.

Aturan: sebuah mutasi hanya disimpan kalau
  1. kandidat asli (_ref.sv -> TopModule) LOLOS, dan
  2. mutannya bisa dikompilasi, dan
  3. testbench GAGAL dengan mismatch > 0.

Kalau mutan LOLOS, itu bukan bug - jadi dibuang. Ini yang bikin
"bug pair" dataset kita benar-benar layak pakai untuk benchmark.
"""

from __future__ import annotations

import argparse
import json
import re
import subprocess
import sys
import time
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent.parent / "src"))

from inject import OPERATORS, diff_line, mutate, to_candidate  # noqa: E402

ROOT = Path(__file__).resolve().parent.parent
ICARUS = Path(r"C:\msys64\ucrt64\bin")
DATA = ROOT / "Dataset" / "patched"
OUT = ROOT / "data" / "injected"
SCRATCH = ROOT / "work" / "inject"

MISMATCH = re.compile(r"Mismatches:\s*(\d+)\s+in\s+(\d+)")

# Batas waktu keras biar simulator yang hang tidak menggantung selamanya.
# Kompilasi modul kecil < 1 dtk; 20 dtk sudah sangat longgar.
TIMEOUT_COMPILE = 20
TIMEOUT_RUN = 60


def simulate(ref: Path, test: Path, dut_src: str, tag: str) -> tuple[str, int, int, str]:
    """Kompilasi + jalankan. Balik (status, mismatch, total, pesan)."""
    d = SCRATCH / tag
    d.mkdir(parents=True, exist_ok=True)
    dut = d / "dut.v"
    exe = d / "sim.vvp"
    dut.write_text(dut_src, encoding="utf-8")
    if exe.exists():
        exe.unlink()

    try:
        c = subprocess.run(
            [str(ICARUS / "iverilog.exe"), "-g2012", "-o", str(exe), str(ref), str(dut), str(test)],
            capture_output=True, text=True, timeout=TIMEOUT_COMPILE,
        )
    except subprocess.TimeoutExpired:
        return "COMPILE_TIMEOUT", -1, -1, f"iverilog > {TIMEOUT_COMPILE}s"
    if c.returncode != 0 or not exe.exists():
        return "COMPILE_FAIL", -1, -1, (c.stdout + c.stderr)[:400]

    try:
        r = subprocess.run(
            [str(ICARUS / "vvp.exe"), str(exe)],
            capture_output=True, text=True, cwd=str(d), timeout=TIMEOUT_RUN,
        )
    except subprocess.TimeoutExpired:
        return "RUN_TIMEOUT", -1, -1, f"vvp > {TIMEOUT_RUN}s"
    m = MISMATCH.search(r.stdout)
    if not m:
        return "NO_RESULT", -1, -1, r.stdout[-400:]
    bad, total = int(m.group(1)), int(m.group(2))
    return ("PASS" if bad == 0 else "FAIL"), bad, total, ""


def say(msg: str = "") -> None:
    """Print dengan flush supaya progress kelihatan langsung (bukan tertahan pipe)."""
    print(msg, flush=True)


def main() -> None:
    ap = argparse.ArgumentParser(description="Bangun dataset bug tervalidasi dari VerilogEval.")
    ap.add_argument("--limit", type=int, default=0, help="maksimal jumlah soal (0 = semua)")
    ap.add_argument("--operators", default="", help="pisah koma; kosong = semua")
    ap.add_argument("--filter", action="append", default=[], help="substring nama soal (bisa diulang)")
    ap.add_argument("--clean", action="store_true", help="hapus data/injected dulu (hasil lama invalid)")
    args = ap.parse_args()

    if args.clean:
        for f in OUT.glob("*.json"):
            f.unlink()
        say(f"bersih: {OUT}")

    OUT.mkdir(parents=True, exist_ok=True)
    only = [s.strip() for s in args.operators.split(",") if s.strip()] or None

    problems = sorted({p.name[: -len("_ref.sv")] for p in DATA.glob("*_ref.sv")})
    if args.filter:
        problems = [p for p in problems if any(f in p for f in args.filter)]
    if args.limit:
        problems = problems[: args.limit]

    say(f"soal: {len(problems)}   operator: {', '.join(only or OPERATORS)}")
    say(f"keluaran: {OUT}\n")

    stats = {"pass_baseline": 0, "skip_baseline": 0, "kept": 0,
             "discard_pass": 0, "discard_compile": 0, "discard_no_result": 0,
             "discard_timeout": 0}
    per_op: dict[str, int] = {k: 0 for k in OPERATORS}
    zero: list[str] = []
    t0 = time.time()

    for n, prob in enumerate(problems, 1):
        ref, test = DATA / f"{prob}_ref.sv", DATA / f"{prob}_test.sv"
        if not test.exists():
            continue

        base = to_candidate(ref.read_text(encoding="utf-8", errors="replace"))
        st, _, _, _ = simulate(ref, test, base, f"{prob}__base")
        if st != "PASS":
            stats["skip_baseline"] += 1
            say(f"[{n}/{len(problems)}] {prob:<26} DILEWATI (baseline {st})")
            continue
        stats["pass_baseline"] += 1

        cands = mutate(base, only)
        if not cands:
            zero.append(prob)
        kept_here = 0
        for k, mut in enumerate(cands):
            if diff_line(base, mut.text) is None:
                continue
            st, bad, total, msg = simulate(ref, test, mut.text, f"{prob}__{mut.name}__{k}")
            if st == "FAIL" and bad > 0:
                stats["kept"] += 1
                per_op[mut.name] = per_op.get(mut.name, 0) + 1
                kept_here += 1
                rec = {
                    "problem": prob,
                    "operator": mut.name,
                    "description": mut.description,
                    "bug_line": mut.line,
                    "detail": mut.detail,
                    "mismatches": bad,
                    "samples": total,
                    "reference": str(ref.relative_to(ROOT)),
                    "testbench": str(test.relative_to(ROOT)),
                    "buggy": mut.text,
                    "fixed": base,
                }
                # Satu (problem, operator) bisa menghasilkan banyak mutan sah
                # (beda baris). Nama berkas disertai baris supaya tidak saling
                # menimpa -> ground-truth lokalisasi tetap utuh semua.
                (OUT / f"{prob}__{mut.name}__L{mut.line}.json").write_text(
                    json.dumps(rec, indent=2), encoding="utf-8"
                )
            elif st == "COMPILE_FAIL":
                stats["discard_compile"] += 1
            elif st == "PASS":
                stats["discard_pass"] += 1
            elif st in ("COMPILE_TIMEOUT", "RUN_TIMEOUT"):
                stats["discard_timeout"] += 1
            else:
                stats["discard_no_result"] += 1

        el = time.time() - t0
        eta = el / n * (len(problems) - n)
        say(f"[{n}/{len(problems)}] {prob:<26} {len(cands):>3} kandidat -> "
            f"{kept_here} bug sah   (sisa ~{eta/60:.1f} menit)")

    say("\n" + "=" * 62)
    say(f"baseline LOLOS        : {stats['pass_baseline']}/{len(problems)}")
    say(f"baseline dilewati     : {stats['skip_baseline']}")
    say(f"pasangan bug disimpan : {stats['kept']}")
    say(f"  dibuang (LOLOS)     : {stats['discard_pass']}   <- bukan bug nyata")
    say(f"  dibuang (kompilasi) : {stats['discard_compile']}")
    say(f"  dibuang (timeout)   : {stats['discard_timeout']}")
    say(f"  dibuang (no result) : {stats['discard_no_result']}")
    say("\nper operator:")
    for k, v in sorted(per_op.items(), key=lambda x: -x[1]):
        say(f"  {k:<26} {v:>4}")
    say(f"\nsoal TANPA kandidat mutasi ({len(zero)}):")
    say("  " + ", ".join(zero))
    say(f"\nwaktu: {(time.time() - t0)/60:.1f} menit")
    say(f"total berkas: {len(list(OUT.glob('*.json')))} di {OUT}")

    # Baris terakhir harus stabil & pendek supaya gampang dipotong tail.
    return stats["kept"]


if __name__ == "__main__":
    main()
