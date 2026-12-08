"""v3 final judge (Blueprint v3 §4.1 item 4). For evaluation ONLY, never used as
feedback to Agent B.

Two layers:
1. Formal equivalence (Yosys 0.66): candidate `TopModule` vs reference `RefModule`.
   - `clk2fflogic`: the clock becomes an ordinary input, so posedge/negedge
     differences and asynchronous reset are visible (without this, the
     `posedge_to_negedge` mutation is judged equivalent).
   - Registers without `initial` start at X (`-set-init-undef -enable_undef`), and
     X in the reference matches anything (`miter -ignore_gold_x`). This matches
     the VerilogEval testbench rules. With `-set-init-zero`, the `initial_value`
     mutation is judged equivalent (tried 25 Nov, Prob104), so that option is not
     used.
   - `sat -tempinduct`: `EQUIVALENT` if induction is proven, `DIFFERENT` if there
     is a counterexample from the initial state, `UNKNOWN` if `maxsteps` is reached
     with no counterexample but induction is unproven, or Yosys runs out of time /
     errors.
2. Fresh stimulus: random differential testbench (`tools/gen_diff_tb.py`) with
   seeds never used during repair.

Report terms: passed = PASS on the feedback testbench; correct = passed + fresh
stimulus PASS + formal is not `DIFFERENT`. The `UNKNOWN` count is always reported.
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
FRESH_SEEDS = (7001, 7002, 7003)  # never used anywhere during repair

VERDICT_EQUIVALENT = "EQUIVALENT"
VERDICT_DIFFERENT = "DIFFERENT"
VERDICT_UNKNOWN = "UNKNOWN"
VERDICTS = (VERDICT_EQUIVALENT, VERDICT_DIFFERENT, VERDICT_UNKNOWN)
# Historical result files use the Indonesian labels; map them on read.
LEGACY_VERDICTS = {"SETARA": VERDICT_EQUIVALENT, "BEDA": VERDICT_DIFFERENT, "TAK-TAHU": VERDICT_UNKNOWN}


def normalize_verdict(value: Optional[str]) -> Optional[str]:
    """Map historical Indonesian verdict labels to English; pass other values through."""
    if value is None:
        return None
    return LEGACY_VERDICTS.get(value, value)


def _yosys() -> str:
    found = shutil.which("yosys")
    return found or str(YOSYS)


@dataclass
class FormalResult:
    verdict: str  # EQUIVALENT / DIFFERENT / UNKNOWN
    detail: str = ""
    seconds: float = 0.0


_ALWAYS_COMB = re.compile(r"(?<![A-Za-z0-9_$])always_comb(?![A-Za-z0-9_$])")


def _for_formal(text: str) -> str:
    """`always_comb` -> `always @*` for Yosys only.

    Yosys rejects an `always_comb` that forms a latch (e.g. an FSM `next` without a
    default value) with ERROR, turning 82 pairs into UNKNOWN. For simulation and
    synthesis the meaning is the same; the latch is modeled by `clk2fflogic`. The
    candidate text graded by the simulator is not changed.
    """
    return _ALWAYS_COMB.sub("always @*", text)


def formal_equiv(ref_text: str, cand_text: str, timeout: int = FORMAL_TIMEOUT, max_steps: int = MAX_STEPS) -> FormalResult:
    import time
    t0 = time.time()
    with tempfile.TemporaryDirectory(prefix="verifix_eq_") as d:
        Path(d, "ref.sv").write_text(_for_formal(ref_text), encoding="utf-8", newline="\n")
        Path(d, "cand.sv").write_text(_for_formal(cand_text), encoding="utf-8", newline="\n")
        # proc -norom: without this, `case` becomes a ROM ($meminit) with no SAT
        # model ("No SAT model available", 72 UNKNOWN pairs in the 25 Nov test).
        script = (
            "read_verilog -sv ref.sv; read_verilog -sv cand.sv; proc -norom; opt_clean; clk2fflogic; "
            "miter -equiv -flatten -make_outputs -ignore_gold_x RefModule TopModule miter; hierarchy -top miter; "
            f"sat -tempinduct -prove trigger 0 -set-init-undef -enable_undef -set-def-inputs -seq 1 -maxsteps {max_steps} miter"
        )
        try:
            p = subprocess.run([_yosys(), "-p", script], cwd=d, capture_output=True, text=True, errors="ignore", timeout=timeout)
        except subprocess.TimeoutExpired:
            return FormalResult(VERDICT_UNKNOWN, f"yosys timeout {timeout}s", round(time.time() - t0, 1))
    out = (p.stdout or "") + (p.stderr or "")
    secs = round(time.time() - t0, 1)
    if "Induction step proven: SUCCESS" in out:
        return FormalResult(VERDICT_EQUIVALENT, "induction proven", secs)
    if "model found for base case: FAIL" in out:
        m = re.findall(r"\[base case (\d+)\]", out)
        return FormalResult(VERDICT_DIFFERENT, f"counterexample at step {m[-1] if m else '?'}", secs)
    if "Reached maximum number of time steps" in out:
        return FormalResult(VERDICT_UNKNOWN, f"no counterexample within {max_steps} steps, induction not proven", secs)
    err = next((l.strip() for l in out.splitlines() if l.startswith("ERROR")), "unknown yosys outcome")
    return FormalResult(VERDICT_UNKNOWN, err[:200], secs)


def single_module_ports(ref_text: str) -> SimpleNamespace:
    """Shape used by `gen_tb` for a single module (Tier S)."""
    m = parse_module(ref_text)
    ins = [p for p in m.ports if p.direction == "input" and p.name != "clk"]
    return SimpleNamespace(
        top_inputs=ins, top_outputs=[p for p in m.ports if p.direction == "output"],
        has_clk=any(p.name == "clk" and p.direction == "input" for p in m.ports),
        resets={p.name: RESET_NAMES[p.name] for p in ins if p.name in RESET_NAMES},
    )


def fresh_stimulus(ref_text: str, cand_text: str, work: Path, seeds: Sequence[int] = FRESH_SEEDS, ports=None) -> dict:
    """PASS on every fresh seed? `ports`: Stitched (Tier X) or None (read from ref)."""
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
    benar = bool(lolos and fresh["ok"] and (fr is None or fr.verdict != VERDICT_DIFFERENT))
    return {
        "lolos": lolos, "fresh_ok": fresh["ok"], "fresh": fresh["seeds"],
        "formal": fr.verdict if fr else None, "formal_detail": fr.detail if fr else None,
        "formal_seconds": fr.seconds if fr else None, "benar": benar,
    }
