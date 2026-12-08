import re
import shutil
import subprocess
from dataclasses import dataclass
from pathlib import Path
from typing import List, Optional

from tools.parse_vcd import VCDParser

# VerilogEval testbench summary line: "Mismatches: 219 in 219 samples".
# This is the ONLY basis for a PASS decision (same as tools/build_dataset.py).
# Do not match "no mismatches": a multi-output testbench prints
# "Hint: Output 'x' has no mismatches." for a healthy output even when another
# output is wrong (the false-PASS bug fixed on 2 Nov 2026).
SUMMARY = re.compile(r"^Mismatches:\s*(\d+)\s+in\s+(\d+)\s+samples", re.M)

# Per-output hints from the testbench, e.g.
# "Hint: Output 'walk_right' has 40 mismatches. First mismatch occurred at time 1050."
# Used only as FEEDBACK for Agent B, never for the PASS decision.
HINT = re.compile(r"^Hint: Output .*$", re.M)

ICARUS_DIR = Path(r"C:\msys64\ucrt64\bin")
TIMEOUT_COMPILE = 90
TIMEOUT_SIM = 180


def _tool(name: str) -> str:
    """iverilog/vvp path: from PATH; if missing, use the built-in MSYS2 location."""
    found = shutil.which(name)
    if found:
        return found
    local = ICARUS_DIR / f"{name}.exe"
    return str(local) if local.exists() else name


def _feedback(logtxt: str, mismatches: Optional[int], total: Optional[int], mismatch_time: Optional[int]) -> List[str]:
    """Simulation result summary that Agent B may see (max 10 lines)."""
    out = [h.strip() for h in HINT.findall(logtxt) if "Total mismatched" not in h]
    if mismatches is not None:
        out.append(f"Mismatches: {mismatches} in {total} samples")
    if mismatch_time is not None and not out:
        out.append(f"mismatch detected at time #{mismatch_time}")
    return out[:10]


@dataclass
class ValidationResult:
    status: str
    mismatch: bool
    cycles: Optional[int] = None
    trace_lines: List[str] = None
    vcd_path: Optional[str] = None
    log_path: Optional[str] = None
    compile_log: Optional[str] = None
    sim_log: Optional[str] = None
    reason: Optional[str] = None
    # Mg6: used by the orchestrator for scoring/rollback.
    mismatches: Optional[int] = None
    first_divergence: Optional[int] = None
    samples: Optional[int] = None  # v3: denominator of the graded score

    def __post_init__(self):
        if self.trace_lines is None:
            self.trace_lines = []
        if self.log_path is None:
            self.log_path = ""


def _run(cmd: List[str], cwd: Path, timeout: int = 60) -> subprocess.CompletedProcess:
    return subprocess.run(cmd, cwd=str(cwd), capture_output=True, text=True, timeout=timeout, errors="ignore")


def graded_score(v: Optional["ValidationResult"]) -> float:
    """v3 graded score (AutoChip scheme, Blueprint v3 §4.1 item 3); larger is better.

    No candidate -2, compile failure / unmeasurable -1, otherwise 1 - mismatch/sample.
    For metrics only; the rollback decision still uses `orchestrator.score_result`.
    """
    if v is None:
        return -2.0
    if v.mismatches is None or not v.samples:
        return -1.0
    return 1.0 - v.mismatches / v.samples


class Validator:
    def __init__(self, workdir: Path = None):
        self.workdir = workdir or Path("work/_validator")
        self.workdir.mkdir(parents=True, exist_ok=True)

    def validate(self, fixed_v_path: str, tb_path: str, top_module: Optional[str] = None, problem_id: Optional[str] = None, ref_v_path: Optional[str] = None) -> ValidationResult:
        fixed_p = Path(fixed_v_path).resolve()
        tb_p = Path(tb_path).resolve()
        ref_p = Path(ref_v_path).resolve() if ref_v_path else None

        if not fixed_p.exists():
            return ValidationResult(status="FAIL", mismatch=True, reason=f"fixed.v not found: {fixed_p}")
        if not tb_p.exists():
            return ValidationResult(status="FAIL", mismatch=True, reason=f"tb not found: {tb_p}")
        if ref_p and not ref_p.exists():
            return ValidationResult(status="FAIL", mismatch=True, reason=f"ref.v not found: {ref_p}")

        run_dir = self.workdir
        run_dir.mkdir(parents=True, exist_ok=True)

        vvp_out = (run_dir / "sim.vvp").resolve()
        vcd_local = run_dir / "wave.vcd"
        compile_log = run_dir / "iverilog.log"
        sim_log = run_dir / "vvp.log"
        # Delete artifacts from the previous run: if this run fails before writing
        # its files, old candidate results must not be read.
        for stale in (vvp_out, vcd_local, compile_log, sim_log):
            if stale.exists():
                stale.unlink()

        cmd_compile = [_tool("iverilog"), "-g2012", "-o", str(vvp_out), str(tb_p), str(fixed_p)]
        if ref_p and fixed_p != ref_p:
            cmd_compile.append(str(ref_p))
        try:
            cp = _run(cmd_compile, cwd=run_dir, timeout=TIMEOUT_COMPILE)
        except subprocess.TimeoutExpired:
            return ValidationResult(status="FAIL", mismatch=True, reason="compile timeout", trace_lines=[f"iverilog timed out after {TIMEOUT_COMPILE}s"])
        compile_txt = (cp.stdout or "") + ("\n---STDERR---\n" + (cp.stderr or ""))
        compile_log.write_text(compile_txt, encoding="utf-8", errors="ignore")
        if cp.returncode != 0 or not vvp_out.exists():
            errs = [l.strip() for l in ((cp.stdout or "") + "\n" + (cp.stderr or "")).splitlines() if l.strip()]
            # an absolute path is useless to the model; the file name is enough
            errs = [re.sub(r"^(?:[A-Za-z]:)?(?:[^\s:\\/]*[\\/])+", "", e) for e in errs]
            trace = ["compile error (iverilog):"] + errs[:9]
            return ValidationResult(status="FAIL", mismatch=True, reason="iverilog compile failed", trace_lines=trace, compile_log=str(compile_log), log_path=str(compile_log))

        try:
            sp = _run([_tool("vvp"), str(vvp_out)], cwd=run_dir, timeout=TIMEOUT_SIM)
        except subprocess.TimeoutExpired:
            # e.g. a combinational loop from an AI candidate: simulation never finishes
            return ValidationResult(status="FAIL", mismatch=True, reason="simulation timeout", trace_lines=[f"simulation did not finish within {TIMEOUT_SIM}s (possible combinational loop or missing clock edge)"], compile_log=str(compile_log))
        logtxt = (sp.stdout or "") + "\n" + (sp.stderr or "")
        sim_log.write_text((sp.stdout or "") + ("\n---STDERR---\n" + (sp.stderr or "")), encoding="utf-8", errors="ignore")

        # Mg6: mismatch count (testbench log) + first divergence point,
        # used by the orchestrator for scoring / rollback.
        mismatches = total = None
        mm = SUMMARY.search(logtxt)
        if mm:
            mismatches, total = int(mm.group(1)), int(mm.group(2))

        vp = VCDParser().parse(vcd_local) if vcd_local.exists() else None
        mismatch_time = vp.find_first_mismatch_time() if vp else None
        if mismatch_time is None:
            m = re.search(r"First mismatch occurred at time (\d+)", logtxt)
            if m:
                mismatch_time = int(m.group(1))
        common = dict(vcd_path=str(vcd_local) if vp else None, log_path=str(sim_log), compile_log=str(compile_log), sim_log=str(sim_log))

        if mismatches == 0:
            return ValidationResult(status="PASS", mismatch=False, cycles=vp.max_time if vp else None, trace_lines=[], reason="ok", mismatches=0, samples=total, **common)

        if mismatches is not None:
            trace = _feedback(logtxt, mismatches, total, mismatch_time)
            return ValidationResult(status="FAIL", mismatch=True, cycles=mismatch_time, trace_lines=trace, reason="mismatch", mismatches=mismatches, first_divergence=mismatch_time, samples=total, **common)

        # No summary line = the testbench did not finish normally. Not proof of a pass.
        return ValidationResult(status="FAIL", mismatch=True, trace_lines=["testbench produced no 'Mismatches: N in M samples' summary"], reason="no-summary", mismatches=None, **common)
