import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent.parent))

from src.agent_c_validator import Validator
import json


def test_prob(prob="Prob012_xnorgate", op="logic_invert"):
    inj = Path(f"data/injected/{prob}__{op}__L8.json")
    if not inj.exists():
        import glob
        cands = glob.glob(f"data/injected/{prob}*")
        if not cands:
            print("no cand")
            return
        inj = Path(cands[0])
    data = json.loads(inj.read_text(encoding="utf-8"))
    fixed = Path("work/_testv_fixed.v")
    buggy = Path("work/_testv_buggy.v")
    fixed.write_text(data["fixed"], encoding="utf-8")
    buggy.write_text(data["buggy"], encoding="utf-8")
    tb = data["testbench"]
    tbp = Path(tb)
    if not tbp.exists():
        tbp = Path("Dataset/patched") / Path(tbp).name
    ref = Path("Dataset/patched") / f"{prob}_ref.sv"
    v = Validator(workdir=Path("work/_testv"))
    rfix = v.validate(str(fixed.resolve()), str(tbp.resolve()), ref_v_path=str(ref.resolve()) if ref.exists() else None)
    print("FIXED:", rfix.status, rfix.mismatch, rfix.reason)
    for t in rfix.trace_lines[:3]:
        print(" ", t)
    v2 = Validator(workdir=Path("work/_testv2"))
    rbug = v2.validate(str(buggy.resolve()), str(tbp.resolve()), ref_v_path=str(ref.resolve()) if ref.exists() else None)
    print("BUGGY:", rbug.status, rbug.mismatch, rbug.reason)
    for t in rbug.trace_lines[:5]:
        print(" ", t)


if __name__ == "__main__":
    test_prob()
