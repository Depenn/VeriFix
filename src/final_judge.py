"""Hakim akhir v3 (Blueprint v3 §4.1 butir 4). HANYA untuk evaluasi, tidak pernah
jadi umpan balik ke Agent B.

Dua lapis:
1. Ekuivalensi formal (Yosys 0.66): kandidat `TopModule` vs referensi `RefModule`.
   - `clk2fflogic`: clock jadi input biasa, jadi beda posedge/negedge dan reset
     asinkron ikut terlihat (tanpa ini, mutasi `posedge_to_negedge` dinilai setara).
   - Register tanpa `initial` mulai dari X (`-set-init-undef -enable_undef`), dan
     X di referensi cocok dengan apa pun (`miter -ignore_gold_x`). Ini sama dengan
     aturan testbench VerilogEval. Dengan `-set-init-zero`, mutasi `initial_value`
     dinilai setara (dicoba 25 Nov, Prob104), jadi opsi itu tidak dipakai.
   - `sat -tempinduct`: SETARA kalau induksi terbukti, BEDA kalau ada contoh dari
     keadaan awal, TAK-TAHU kalau sampai `maxsteps` tidak ada contoh tapi induksi
     belum terbukti, atau Yosys kehabisan waktu / error.
2. Stimulus baru: testbench diferensial acak (`tools/gen_diff_tb.py`) dengan seed
   yang tidak pernah dipakai selama perbaikan.

Istilah laporan: lolos = PASS testbench umpan balik; benar = lolos + stimulus baru
PASS + formal bukan BEDA. Jumlah TAK-TAHU selalu dilaporkan.
"""

from __future__ import annotations

import re
import shutil
import subprocess
import tempfile
from dataclasses import dataclass
from pathlib import Path
from types import SimpleNamespace
from typing import Optional, Sequence

from src.agent_c_validator import Validator
from tools.gen_diff_tb import gen_tb
from tools.stitch import RESET_NAMES, parse_module

YOSYS = Path(r"C:\msys64\ucrt64\bin\yosys.exe")
FORMAL_TIMEOUT = 300
MAX_STEPS = 24
FRESH_SEEDS = (7001, 7002, 7003)  # tidak dipakai di mana pun selama perbaikan


def _yosys() -> str:
    found = shutil.which("yosys")
    return found or str(YOSYS)


@dataclass
class FormalResult:
    verdict: str  # SETARA / BEDA / TAK-TAHU
    detail: str = ""
    seconds: float = 0.0


_ALWAYS_COMB = re.compile(r"(?<![A-Za-z0-9_$])always_comb(?![A-Za-z0-9_$])")


def _for_formal(text: str) -> str:
    """`always_comb` -> `always @*` untuk Yosys saja.

    Yosys menolak `always_comb` yang membentuk latch (mis. `next` FSM tanpa nilai
    bawaan) dengan ERROR, sehingga 82 pasangan jadi TAK-TAHU. Untuk simulasi dan
    sintesis artinya sama; latch-nya dimodelkan `clk2fflogic`. Teks kandidat yang
    dinilai simulator tidak diubah.
    """
    return _ALWAYS_COMB.sub("always @*", text)


def formal_equiv(ref_text: str, cand_text: str, timeout: int = FORMAL_TIMEOUT, max_steps: int = MAX_STEPS) -> FormalResult:
    import time
    t0 = time.time()
    with tempfile.TemporaryDirectory(prefix="verifix_eq_") as d:
        Path(d, "ref.sv").write_text(_for_formal(ref_text), encoding="utf-8", newline="\n")
        Path(d, "cand.sv").write_text(_for_formal(cand_text), encoding="utf-8", newline="\n")
        # proc -norom: tanpa ini, `case` jadi ROM ($meminit) yang tidak punya model
        # SAT ("No SAT model available", 72 pasangan TAK-TAHU pada uji 25 Nov).
        script = (
            "read_verilog -sv ref.sv; read_verilog -sv cand.sv; proc -norom; opt_clean; clk2fflogic; "
            "miter -equiv -flatten -make_outputs -ignore_gold_x RefModule TopModule miter; hierarchy -top miter; "
            f"sat -tempinduct -prove trigger 0 -set-init-undef -enable_undef -set-def-inputs -seq 1 -maxsteps {max_steps} miter"
        )
        try:
            p = subprocess.run([_yosys(), "-p", script], cwd=d, capture_output=True, text=True, errors="ignore", timeout=timeout)
        except subprocess.TimeoutExpired:
            return FormalResult("TAK-TAHU", f"yosys timeout {timeout}s", round(time.time() - t0, 1))
    out = (p.stdout or "") + (p.stderr or "")
    secs = round(time.time() - t0, 1)
    if "Induction step proven: SUCCESS" in out:
        return FormalResult("SETARA", "induction proven", secs)
    if "model found for base case: FAIL" in out:
        m = re.findall(r"\[base case (\d+)\]", out)
        return FormalResult("BEDA", f"counterexample at step {m[-1] if m else '?'}", secs)
    if "Reached maximum number of time steps" in out:
        return FormalResult("TAK-TAHU", f"no counterexample within {max_steps} steps, induction not proven", secs)
    err = next((l.strip() for l in out.splitlines() if l.startswith("ERROR")), "unknown yosys outcome")
    return FormalResult("TAK-TAHU", err[:200], secs)


def single_module_ports(ref_text: str) -> SimpleNamespace:
    """Bentuk yang dipakai `gen_tb` untuk satu modul (Tier S)."""
    m = parse_module(ref_text)
    ins = [p for p in m.ports if p.direction == "input" and p.name != "clk"]
    return SimpleNamespace(
        top_inputs=ins, top_outputs=[p for p in m.ports if p.direction == "output"],
        has_clk=any(p.name == "clk" and p.direction == "input" for p in m.ports),
        resets={p.name: RESET_NAMES[p.name] for p in ins if p.name in RESET_NAMES},
    )


def fresh_stimulus(ref_text: str, cand_text: str, work: Path, seeds: Sequence[int] = FRESH_SEEDS, ports=None) -> dict:
    """PASS di semua seed baru? `ports`: Stitched (Tier X) atau None (dibaca dari ref)."""
    ports = ports or single_module_ports(ref_text)
    v = Validator(workdir=work / "_v")
    out = {}
    for s in seeds:
        d = work / f"fresh_{s}"
        d.mkdir(parents=True, exist_ok=True)
        (d / "ref.sv").write_text(ref_text, encoding="utf-8", newline="\n")
        (d / "cand.sv").write_text(cand_text, encoding="utf-8", newline="\n")
        (d / "tb.sv").write_text(gen_tb(ports, s), encoding="utf-8", newline="\n")
        r = v.validate(str(d / "cand.sv"), str(d / "tb.sv"), ref_v_path=str(d / "ref.sv"))
        out[s] = {"status": r.status, "mismatches": r.mismatches}
    return {"ok": all(x["status"] == "PASS" for x in out.values()), "seeds": out}


def judge(ref_text: str, cand_text: str, lolos: bool, work: Path, ports=None, formal: bool = True) -> dict:
    fresh = fresh_stimulus(ref_text, cand_text, work, ports=ports)
    fr: Optional[FormalResult] = formal_equiv(ref_text, cand_text) if formal else None
    benar = bool(lolos and fresh["ok"] and (fr is None or fr.verdict != "BEDA"))
    return {
        "lolos": lolos, "fresh_ok": fresh["ok"], "fresh": fresh["seeds"],
        "formal": fr.verdict if fr else None, "formal_detail": fr.detail if fr else None,
        "formal_seconds": fr.seconds if fr else None, "benar": benar,
    }
