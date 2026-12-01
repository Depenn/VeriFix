"""F2 evidence package completion criterion: 737/737 pairs produce valid evidence.

Valid means: there is a wrong output, the table contains the first mismatch row, in that
row at least one wrong output has expected value != actual value, and no internal signal
name of the reference module (identifier that is not a port) appears in the evidence.
Output: `results/f2_evidence_check.json`.

  python scripts/f2_evidence_check.py [--workers 8]
"""

from __future__ import annotations

import argparse
import json
import sys
import tempfile
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT))

from src.agent_c_validator import Validator  # noqa: E402
from src.evidence import build_evidence  # noqa: E402
from tools.stitch import parse_module  # noqa: E402


def internal_names(ref_text: str) -> set:
    m = parse_module(ref_text)
    return set(m.identifiers) - {p.name for p in m.ports}


def keys_of(ev: dict) -> set:
    out = set(ev["columns"].get("inputs", [])) | set(ev["columns"].get("outputs", []))
    out |= {f["output"] for f in ev["failing_outputs"]}
    for r in ev["table"]:
        out |= set(r["inputs"]) | set(r["expected"]) | set(r["actual"])
    return out


def check(path: Path) -> dict:
    d = json.loads(path.read_text(encoding="utf-8"))
    prob = d["problem"]
    ref = ROOT / "Dataset" / "patched" / f"{prob}_ref.sv"
    with tempfile.TemporaryDirectory() as w:
        w = Path(w)
        (w / "cand.sv").write_text(d["buggy"], encoding="utf-8", newline="\n")
        r = Validator(workdir=w / "v").validate(str(w / "cand.sv"), str(ROOT / "Dataset" / "patched" / f"{prob}_test.sv"), ref_v_path=str(ref))
        log = Path(r.sim_log).read_text(encoding="utf-8", errors="ignore") if r.sim_log else ""
        ev = build_evidence(log, Path(r.vcd_path) if r.vcd_path else None)
    problems = []
    if not ev["failing_outputs"]:
        problems.append("no failing output")
    first = [row for row in ev["table"] if row["first_mismatch"]]
    if not first:
        problems.append("no first-mismatch row")
    elif not any(first[0]["expected"][o] != first[0]["actual"][o] for o in first[0]["expected"]):
        problems.append("first-mismatch row shows no difference")
    leak = keys_of(ev) & internal_names(ref.read_text(encoding="utf-8"))
    if leak:
        problems.append(f"internal reference names in evidence: {sorted(leak)}")
    return {"pair": path.stem, "ok": not problems, "problems": problems, "rows": len(ev["table"])}


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument("--workers", type=int, default=8)
    args = ap.parse_args()
    pairs = sorted((ROOT / "data" / "injected").glob("*.json"))
    rows = list(ThreadPoolExecutor(args.workers).map(check, pairs))
    bad = [r for r in rows if not r["ok"]]
    print(f"valid evidence {len(rows) - len(bad)}/{len(rows)}")
    for r in bad[:30]:
        print(" ", r["pair"], r["problems"])
    (ROOT / "results" / "f2_evidence_check.json").write_text(json.dumps({"valid": len(rows) - len(bad), "total": len(rows), "invalid": bad}, indent=2), encoding="utf-8")


if __name__ == "__main__":
    main()
