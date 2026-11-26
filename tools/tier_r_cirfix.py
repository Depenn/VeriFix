"""Uji kelayakan Tier R dari CirFix (F5, `Documentation/F5/Rencana.md` §6). Batas 4 jam.

CirFix (Ahmad et al., ASPLOS 2022; github.com/hammad-a/verilog_repair, lisensi MIT):
bug ditanam oleh tiga ahli hardware (berkas `*_wadden_*`, `*_kgoliya_*`, `*_ssscrazy_*`).
Hanya proyek SATU modul yang dipakai (pipeline VeriFix = satu `TopModule`).

Per skenario (benar = `<proyek>.v`, rusak = berkas ahli):
  (i)   ref vs ref lolos testbench diferensial (`tools/gen_diff_tb.py`) di 3 seed;
  (ii)  kode rusak GAGAL di testbench diferensial seed 42 (yang dipakai sebagai umpan balik);
  (iii) Agent A v3 bisa mengurai modul (graf kerucut terbentuk);
  (iv)  informasi saja: testbench ASLI CirFix di Icarus memberi keluaran berbeda untuk
        kode benar vs rusak (berkas output.txt atau stdout).
Lolos (i)-(iii) -> disimpan di `data/tier_r/<skenario>/` (buggy.sv, ref.sv, tb.sv,
spec.txt, meta.json) + manifest dengan SHA-256.

Spec: CirFix tidak punya spec bahasa alami. Supaya tidak ada informasi dari penulis
VeriFix (yang sudah melihat perbaikannya), spec = kalimat netral tetap + daftar port
dari kode rusak; komentar asli di kode rusak tetap ada di listing kode.

  python tools/tier_r_cirfix.py --src <folder berisi <proyek>/*.v hasil ekstraksi>
"""

from __future__ import annotations

import argparse
import hashlib
import json
import re
import shutil
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT))

from src.agent_a_v3 import localize_v3  # noqa: E402
from src.agent_c_validator import Validator  # noqa: E402
from src.final_judge import single_module_ports  # noqa: E402
from tools.gen_diff_tb import gen_tb  # noqa: E402
from tools.stitch import RESET_NAMES  # noqa: E402

ICARUS = Path(r"C:\msys64\ucrt64\bin")
PROJECTS = {  # proyek satu-modul: berkas benar, testbench asli
    "decoder_3_to_8": ("decoder_3_to_8.v", "decoder_3_to_8_tb.v"),
    "first_counter_overflow": ("first_counter_overflow.v", "first_counter_tb_t3.v"),
    "flip_flop": ("tff.v", "tff_tb.v"),
    "fsm_full": ("fsm_full.v", "fsm_full_tb.v"),
    "lshift_reg": ("lshift_reg.v", "lshift_reg_tb.v"),
    "mux_4_1": ("mux_4_1.v", "mux_4_1_tb.v"),
    "sdram_controller": ("sdram_controller.v", "sdram_controller_tb.v"),
}
EXPERT = re.compile(r"_(wadden|kgoliya|ssscrazy)_buggy\d*\.v$")
CHECK_SEEDS = (1001, 1002, 1003)
TB_SEED = 42
SPEC = ("The module TopModule below is a hardware design taken from an open-source project. "
        "It contains a functional bug: its outputs differ from the intended design for some input sequences. "
        "Keep the module name and all port names and directions unchanged.\n\nPorts: {ports}\n")


def rename(text: str, name: str) -> str:
    return re.sub(r"\bmodule\s+\w+", f"module {name}", text, count=1)


class Unsupported(ValueError):
    pass


def strip_planter_notes(good: str, buggy: str) -> str:
    """Buang komentar yang HANYA ada di kode rusak (catatan penanam bug, mis.
    "This change is category 1..." atau "Hammad: This does not compile").

    Mekanis: baris komentar-saja yang tidak ada di kode benar dihapus; pada baris kode
    yang tidak ada di kode benar, komentar `//` di ujungnya dihapus. Komentar yang juga
    ada di kode benar tetap (bukan petunjuk).
    """
    good_lines = {l.strip() for l in good.split("\n")}
    out = []
    for l in buggy.split("\n"):
        s = l.strip()
        if s in good_lines:
            out.append(l)
        elif s.startswith("//") or (s.startswith("/*") and s.endswith("*/")):
            continue
        elif "//" in l:
            out.append(l.split("//", 1)[0].rstrip())
        else:
            out.append(l)
    return "\n".join(out)


def to_ansi(text: str) -> str:
    """Header non-ANSI (`module m(a, b); input a; output reg b;`) -> ANSI, mekanis.

    Diterapkan sama persis ke kode benar dan rusak. Deklarasi I/O di badan dihapus,
    `reg`/`wire` untuk port dilebur ke header. `clock` -> `clk` (testbench diferensial
    mengenali clock dari namanya). Lebar berparameter dan `inout` tidak didukung.
    """
    m = re.search(r"\bmodule\s+(\w+)\s*\((.*?)\)\s*;", text, re.S)
    if not m:
        raise Unsupported("no module header")
    header_ports = re.sub(r"//[^\n]*|/\*.*?\*/", "", m.group(2), flags=re.S)
    if re.search(r"\b(input|output|inout)\b", header_ports):
        out = text  # sudah ANSI
    else:
        order = [p.strip() for p in header_ports.split(",") if p.strip()]
        info = {}
        lines = text[m.end():].split("\n")
        keep = []
        for raw in lines:
            code = raw.split("//", 1)[0]
            d = re.match(r"^\s*(input|output|inout)\b\s*(reg\b)?\s*(\[[^\]]*\])?\s*([\w\s,]+);\s*$", code)
            if d:
                if d.group(1) == "inout":
                    raise Unsupported("inout port")
                rng = d.group(3) or ""
                if rng and not re.fullmatch(r"\[\s*\d+\s*:\s*\d+\s*\]", rng):
                    raise Unsupported(f"parameterized range {rng}")
                for n in (x.strip() for x in d.group(4).split(",")):
                    info[n] = {"dir": d.group(1), "reg": bool(d.group(2)), "rng": rng.replace(" ", "")}
                continue
            r = re.match(r"^(\s*)(reg|wire)\b\s*(\[[^\]]*\])?\s*([\w\s,]+);(.*)$", code)
            if r and info:
                names = [x.strip() for x in r.group(4).split(",")]
                rest = []
                for n in names:
                    if n in info:
                        if r.group(2) == "reg":
                            info[n]["reg"] = True
                    else:
                        rest.append(n)
                if len(rest) == len(names):
                    keep.append(raw)
                elif rest:
                    keep.append(f"{r.group(1)}{r.group(2)} {r.group(3) + ' ' if r.group(3) else ''}{', '.join(rest)};")
                continue
            keep.append(raw)
        missing = [p for p in order if p not in info]
        if missing:
            raise Unsupported(f"no direction for {missing}")
        decl = [f"  {info[p]['dir']}{' reg' if info[p]['reg'] else ''}{' ' + info[p]['rng'] if info[p]['rng'] else ''} {p}" for p in order]
        out = text[:m.start()] + f"module {m.group(1)} (\n" + ",\n".join(decl) + "\n);" + "\n".join(keep)
    if re.search(r"\binput\s+clock\b", out) and not re.search(r"\bclk\b", out):
        out = re.sub(r"\bclock\b", "clk", out)
    return out


def ports_obj(ref_text: str):
    ns = single_module_ports(ref_text)
    # `rstn` (aktif rendah, tff dan lshift_reg) tidak ada di RESET_NAMES tier X; ditambah di sini saja
    names = {**RESET_NAMES, "rstn": 0}
    resets = {p.name: names[p.name] for p in ns.top_inputs if p.name in names}
    from types import SimpleNamespace
    return SimpleNamespace(top_inputs=ns.top_inputs, top_outputs=ns.top_outputs, has_clk=ns.has_clk, resets=resets)


def run_original_tb(design: Path, tb: Path, work: Path) -> str:
    work.mkdir(parents=True, exist_ok=True)
    exe = work / "a.vvp"
    c = subprocess.run([str(ICARUS / "iverilog.exe"), "-g2012", "-o", str(exe), str(design), str(tb)],
                       capture_output=True, text=True, timeout=60)
    if c.returncode != 0:
        return "COMPILE_FAIL: " + (c.stdout + c.stderr)[:200]
    for f in work.glob("output*.txt"):
        f.unlink()
    try:
        r = subprocess.run([str(ICARUS / "vvp.exe"), "-n", str(exe)], capture_output=True, text=True, cwd=str(work), timeout=120)
    except subprocess.TimeoutExpired:
        return "TIMEOUT"
    files = "".join(f.read_text(errors="ignore") for f in sorted(work.glob("*.txt")))
    return re.sub(r"VCD info:.*\n", "", r.stdout) + files


def sha(p: Path) -> str:
    return hashlib.sha256(p.read_bytes()).hexdigest()


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument("--src", required=True)
    ap.add_argument("--out", default=str(ROOT / "data" / "tier_r"))
    args = ap.parse_args()
    src, out = Path(args.src), Path(args.out)
    out.mkdir(parents=True, exist_ok=True)
    work = ROOT / "work" / "tier_r"
    v = Validator(workdir=work / "_validator")
    weights = json.loads((ROOT / "eval" / "agent_a_v3_freeze.json").read_text(encoding="utf-8"))["weights"]
    recs = []
    for proj, (good_name, tb_name) in PROJECTS.items():
        good_raw = (src / proj / good_name).read_text(encoding="utf-8", errors="replace")
        try:
            good = to_ansi(good_raw)
        except Unsupported as e:
            for bf in sorted((src / proj).glob("*.v")):
                if EXPERT.search(bf.name):
                    recs.append({"scenario": f"{proj}__{bf.stem}", "project": proj, "ok": False, "error": f"unsupported: {e}"})
                    print(f"{proj}__{bf.stem}: DROP unsupported: {e}", flush=True)
            continue
        ref = rename(good, "RefModule")
        for bf in sorted((src / proj).glob("*.v")):
            if not EXPERT.search(bf.name):
                continue
            scen = f"{proj}__{bf.stem}"
            rec = {"scenario": scen, "project": proj, "buggy_file": bf.name, "good_file": good_name, "ok": False}
            try:
                buggy_raw = strip_planter_notes(good_raw, bf.read_text(encoding="utf-8", errors="replace"))
                buggy = rename(to_ansi(buggy_raw), "TopModule")
                ports = ports_obj(ref)
                d = work / scen
                if d.exists():
                    shutil.rmtree(d)
                d.mkdir(parents=True)
                (d / "ref.sv").write_text(ref, encoding="utf-8", newline="\n")
                (d / "good_top.sv").write_text(rename(good, "TopModule"), encoding="utf-8", newline="\n")
                (d / "buggy.sv").write_text(buggy, encoding="utf-8", newline="\n")
                ok_i = True
                for s in CHECK_SEEDS:
                    (d / f"tb{s}.sv").write_text(gen_tb(ports, s), encoding="utf-8", newline="\n")
                    ok_i &= v.validate(str(d / "good_top.sv"), str(d / f"tb{s}.sv"), ref_v_path=str(d / "ref.sv")).status == "PASS"
                tb = gen_tb(ports, TB_SEED)
                (d / "tb.sv").write_text(tb, encoding="utf-8", newline="\n")
                r2 = v.validate(str(d / "buggy.sv"), str(d / "tb.sv"), ref_v_path=str(d / "ref.sv"))
                rec["buggy_status"], rec["mismatches"] = r2.status, r2.mismatches
                ok_ii = r2.status == "FAIL" and (r2.mismatches or 0) > 0
                try:
                    log = Path(r2.sim_log).read_text(encoding="utf-8", errors="ignore") if r2.sim_log else ""
                    ranked = localize_v3(buggy, log, weights)
                    ok_iii = bool(ranked)
                    rec["n_fragments"] = len(ranked)
                except Exception as e:
                    ok_iii, rec["agent_a_error"] = False, f"{type(e).__name__}: {e}"[:160]
                o_good = run_original_tb(src / proj / good_name, src / proj / tb_name, d / "orig_good")
                o_bug = run_original_tb(bf, src / proj / tb_name, d / "orig_bug")
                rec["orig_tb_distinguishes"] = (o_good != o_bug) and not o_good.startswith("COMPILE_FAIL")
                rec["orig_tb_compile"] = not o_good.startswith("COMPILE_FAIL") and not o_bug.startswith("COMPILE_FAIL")
                rec["checks"] = {"i_ref_vs_ref": ok_i, "ii_buggy_fails": ok_ii, "iii_agent_a_parses": ok_iii}
                if all(rec["checks"].values()):
                    pdir = out / scen
                    pdir.mkdir(parents=True, exist_ok=True)
                    pnames = ", ".join([f"input {p.range_text + ' ' if p.range_text else ''}{p.name}" for p in ports.top_inputs]
                                       + [f"output {p.range_text + ' ' if p.range_text else ''}{p.name}" for p in ports.top_outputs])
                    files = {"buggy.sv": buggy, "ref.sv": ref, "tb.sv": tb,
                             "spec.txt": SPEC.format(ports=("input clk, " if ports.has_clk else "") + pnames)}
                    for n, t in files.items():
                        (pdir / n).write_text(t, encoding="utf-8", newline="\n")
                    import difflib
                    ga, ba = rename(good, "TopModule").split("\n"), buggy.split("\n")
                    # baris di kode RUSAK yang berbeda dari kode benar (atau tempat baris dihapus)
                    bug_lines = sorted({j + 1 for t, _i1, _i2, j1, j2 in difflib.SequenceMatcher(a=ga, b=ba, autojunk=False).get_opcodes()
                                        if t != "equal" for j in (range(j1, j2) if j2 > j1 else [max(0, j1 - 1)])})
                    meta = {"scenario": scen, "source": "CirFix (MIT), github.com/hammad-a/verilog_repair branch iverilog",
                            "project": proj, "buggy_file": bf.name, "good_file": good_name, "tb_seed": TB_SEED,
                            "bug_lines": bug_lines, "same_line_count": len(ga) == len(ba), "lines": len(ba)}
                    (pdir / "meta.json").write_text(json.dumps(meta, indent=2), encoding="utf-8", newline="\n")
                    rec["sha256"] = {n: sha(pdir / n) for n in [*files, "meta.json"]}
                    rec["ok"] = True
            except Exception as e:
                rec["error"] = f"{type(e).__name__}: {e}"[:200]
            recs.append(rec)
            print(f"{scen}: {'OK' if rec['ok'] else 'DROP'} {rec.get('checks')} mism={rec.get('mismatches')} "
                  f"orig_tb={rec.get('orig_tb_distinguishes')} {rec.get('error', '')}", flush=True)
    man = {"kept": sum(r["ok"] for r in recs), "tried": len(recs), "scenarios": recs}
    (out / "manifest.json").write_text(json.dumps(man, indent=2), encoding="utf-8", newline="\n")
    print(f"kept {man['kept']}/{man['tried']}")


if __name__ == "__main__":
    main()
