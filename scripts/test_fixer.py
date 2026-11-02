import json
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT))

from src.agent_a_localizer import Localizer
from src.agent_b_fixer import Fixer, build_messages, line_guard, parse_code
from src.agent_c_validator import Validator
from src.spec import load_spec

WORK = ROOT / "work" / "fixer_e2e"
WORK.mkdir(parents=True, exist_ok=True)

ORIG = """module TopModule (
    input  wire a,
    input  wire b,
    output wire y
);
    assign y = ~(a ^ b);
endmodule
"""


def unit_guard():
    ok, ch, vi = line_guard(ORIG, ORIG, [6])
    assert ok and ch == [], (ok, ch, vi)

    good = ORIG.replace("~(a ^ b)", "a ^ b")
    ok, ch, vi = line_guard(ORIG, good, [6])
    assert ok, (ch, vi)
    print("unit guard: only-suspect edit -> PASS")

    bad = ORIG.replace("input  wire b", "input  wire b_bad")
    ok, ch, vi = line_guard(ORIG, bad, [6])
    assert not ok and 3 in vi, (ch, vi)
    print("unit guard: out-of-suspect edit -> REJECTED", vi)

    nlines = len(ORIG.splitlines())
    bad2 = ORIG.replace("endmodule", "initial $display(\"cheat\");\nendmodule")
    ok, ch, vi = line_guard(ORIG, bad2, [2])
    assert not ok, (ch, vi)
    print("unit guard: appended cheat line -> REJECTED", vi)


def unit_parse():
    t = "bla\n```verilog\nmodule TopModule; endmodule\n```\nafter"
    assert "module TopModule" in parse_code(t)
    print("unit parse: fenced block extracted OK")


def tb_guard():
    out = subprocess.run([sys.executable, str(ROOT / "tools" / "tb_guard.py"), "snapshot"], capture_output=True, text=True, cwd=str(ROOT))
    print("tb_guard snapshot:", out.stdout.strip() or out.stderr.strip())
    out = subprocess.run([sys.executable, str(ROOT / "tools" / "tb_guard.py"), "verify"], capture_output=True, text=True, cwd=str(ROOT))
    print("tb_guard verify:", out.stdout.strip() or out.stderr.strip())
    assert out.returncode == 0, out.stdout + out.stderr


def e2e():
    inj = ROOT / "data" / "injected" / "Prob012_xnorgate__logic_invert__L8.json"
    data = json.loads(inj.read_text(encoding="utf-8"))
    buggy = WORK / "buggy.v"
    buggy.write_text(data["buggy"], encoding="utf-8")

    suspects = Localizer().localize(buggy)
    print(f"Agent A suspects: {[(s.line, s.rule, s.confidence) for s in suspects[:6]]}")

    fixer = Fixer(results_dir=str(ROOT / "results"))
    r1 = fixer.fix(data["buggy"], suspects, spec=load_spec(data["problem"]))
    print(f"Agent B (call 1): guard_ok={r1.guard_ok} cached={r1.cached} attempts={r1.attempts} changed={r1.changed_lines} viol={r1.guard_violation} err={r1.error}")
    if r1.error or not r1.candidate:
        print("E2E: API call failed, stopping here (see error above)")
        return

    cand = WORK / "candidate.v"
    cand.write_text(r1.candidate, encoding="utf-8")

    tb = Path(data["testbench"])
    if not tb.exists():
        tb = ROOT / "Dataset" / "patched" / tb.name
    ref = ROOT / "Dataset" / "patched" / f"{data['problem']}_ref.sv"

    v = Validator(workdir=WORK / "sim")
    res = v.validate(str(cand), str(tb), ref_v_path=str(ref) if ref.exists() else None)
    print(f"Agent C: {res.status} mismatch={res.mismatch} reason={res.reason} trace={res.trace_lines}")

    r2 = fixer.fix(data["buggy"], suspects, spec=load_spec(data["problem"]))
    print(f"Agent B (call 2, replay): cached={r2.cached} (must be True = 0 API quota)")
    assert r2.cached, "replay cache failed"

    n = len(list((ROOT / "results").glob("fix_*.json")))
    print(f"results/ recordings: {n} file(s)")
    assert n >= 1

    out = subprocess.run([sys.executable, str(ROOT / "tools" / "tb_guard.py"), "verify"], capture_output=True, text=True, cwd=str(ROOT))
    print("tb_guard final verify:", out.stdout.strip() or out.stderr.strip())
    assert out.returncode == 0
    print(f"E2E RESULT: {res.status}")


if __name__ == "__main__":
    print("== unit: line guard ==")
    unit_guard()
    print("== unit: parse ==")
    unit_parse()
    print("== tb_guard ==")
    tb_guard()
    print("== E2E A->B->C ==")
    e2e()
