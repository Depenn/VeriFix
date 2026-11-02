import re
import subprocess
from dataclasses import dataclass
from pathlib import Path
from typing import List, Optional

from tools.parse_vcd import VCDParser

# Baris ringkasan testbench VerilogEval: "Mismatches: 219 in 219 samples".
# Ini SATU-SATUNYA dasar keputusan PASS (sama dengan tools/build_dataset.py).
# Jangan mencocokkan "no mismatches": testbench multi-output mencetak
# "Hint: Output 'x' has no mismatches." untuk output yang sehat walaupun
# output lain salah (bug PASS palsu yang diperbaiki 2 Nov 2026).
SUMMARY = re.compile(r"^Mismatches:\s*(\d+)\s+in\s+(\d+)\s+samples", re.M)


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
    # Mg6: dipakai Orchestrator untuk scoring/rollback.
    mismatches: Optional[int] = None
    first_divergence: Optional[int] = None

    def __post_init__(self):
        if self.trace_lines is None:
            self.trace_lines = []
        if self.log_path is None:
            self.log_path = ""


def _run(cmd: List[str], cwd: Path, timeout: int = 60) -> subprocess.CompletedProcess:
    return subprocess.run(cmd, cwd=str(cwd), capture_output=True, text=True, timeout=timeout, errors="ignore")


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
        compile_log = run_dir / "iverilog.log"
        cmd_compile = ["iverilog", "-g2012", "-o", str(vvp_out), str(tb_p), str(fixed_p)]
        if ref_p and fixed_p != ref_p:
            cmd_compile.append(str(ref_p))
        cp = _run(cmd_compile, cwd=run_dir, timeout=90)
        compile_log.write_text((cp.stdout or "") + ("\n---STDERR---\n" + (cp.stderr or "")), encoding="utf-8", errors="ignore")
        if cp.returncode != 0:
            return ValidationResult(status="FAIL", mismatch=True, reason="iverilog compile failed", compile_log=str(compile_log), log_path=str(compile_log))

        vcd_local = run_dir / "wave.vcd"
        sim_log = run_dir / "vvp.log"
        sp = _run(["vvp", str(vvp_out)], cwd=run_dir, timeout=180)
        sim_log.write_text((sp.stdout or "") + ("\n---STDERR---\n" + (sp.stderr or "")), encoding="utf-8", errors="ignore")
        if not vcd_local.exists():
            return ValidationResult(status="FAIL", mismatch=True, reason="VCD not produced", compile_log=str(compile_log), sim_log=str(sim_log), log_path=str(sim_log))

        vp = VCDParser().parse(vcd_local)
        logtxt = (sp.stdout or "") + "\n" + (sp.stderr or "")

        mismatch_time = vp.find_first_mismatch_time()
        if mismatch_time is None:
            m = re.search(r"First mismatch occurred at time (\d+)", logtxt)
            if m:
                mismatch_time = int(m.group(1))

        # Mg6: jumlah mismatch (log testbench) + titik divergensi pertama,
        # dipakai Orchestrator untuk scoring / rollback.
        mismatches = None
        mm = SUMMARY.search(logtxt)
        if mm:
            mismatches = int(mm.group(1))

        if mismatches == 0:
            return ValidationResult(status="PASS", mismatch=False, cycles=vp.max_time, trace_lines=[], vcd_path=str(vcd_local), log_path=str(sim_log), compile_log=str(compile_log), sim_log=str(sim_log), reason="ok", mismatches=0)

        if mismatch_time is not None:
            trace = [f"mismatch detected at time #{mismatch_time}"][:10]
            return ValidationResult(status="FAIL", mismatch=True, cycles=mismatch_time, trace_lines=trace, vcd_path=str(vcd_local), log_path=str(sim_log), compile_log=str(compile_log), sim_log=str(sim_log), reason="mismatch", mismatches=mismatches, first_divergence=mismatch_time)

        if mismatches is not None:
            trace = ["simulation indicates mismatch (log)"][:10]
            return ValidationResult(status="FAIL", mismatch=True, trace_lines=trace, vcd_path=str(vcd_local), log_path=str(sim_log), compile_log=str(compile_log), sim_log=str(sim_log), reason="log-mismatch", mismatches=mismatches)

        # Tidak ada baris ringkasan = testbench tidak selesai normal. Bukan bukti lolos.
        return ValidationResult(status="FAIL", mismatch=True, trace_lines=["testbench produced no 'Mismatches: N in M samples' summary"], vcd_path=str(vcd_local), log_path=str(sim_log), compile_log=str(compile_log), sim_log=str(sim_log), reason="no-summary", mismatches=mismatches)
