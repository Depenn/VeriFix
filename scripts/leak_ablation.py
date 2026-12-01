"""Experiment: how large is the effect of leaking the spec to Agent B?

The same pairs are run twice through the Orchestrator:
  leaky : spec = `description` from the bug injector (old behaviour, before 2 Nov 2026)
  real  : spec = `Dataset/Verilog-eval/<problem>_prompt.txt` (current behaviour)

The `leaky` condition exists only in this script, for documentation. The main pipeline
(`run_pipeline.py`) always uses the real spec.

Example:
  python scripts/leak_ablation.py --pairs 10 --seed 42
Output: results/leak_ablation/summary.csv
"""

from __future__ import annotations

import argparse
import csv
import json
import random
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT))

from src.orchestrator import Orchestrator  # noqa: E402
from src.spec import load_spec  # noqa: E402


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument("--pairs", type=int, default=10)
    ap.add_argument("--seed", type=int, default=42)
    ap.add_argument("--out", default=str(ROOT / "results" / "leak_ablation"))
    args = ap.parse_args()

    all_pairs = sorted(p.stem for p in (ROOT / "data" / "injected").glob("*.json"))
    names = random.Random(args.seed).sample(all_pairs, args.pairs)
    out = Path(args.out)

    rows = []
    for cond in ("leaky", "real"):
        orch = Orchestrator(results_dir=str(out / cond), work_dir=str(ROOT / "work" / "leak_ablation" / cond))
        for name in names:
            d = json.loads((ROOT / "data" / "injected" / f"{name}.json").read_text(encoding="utf-8"))
            spec = d["description"] if cond == "leaky" else load_spec(d["problem"])
            print(f"\n===== [{cond}] {name} =====", flush=True)
            rec = orch.run(
                buggy=d["buggy"],
                tb_path=str(ROOT / "Dataset" / "patched" / f"{d['problem']}_test.sv"),
                ref_path=str(ROOT / "Dataset" / "patched" / f"{d['problem']}_ref.sv"),
                spec=spec,
                problem_id=d["problem"],
                operator=d["operator"],
                bug_line=d["bug_line"],
                key=name,
            )
            rows.append({
                "condition": cond, "pair": name, "operator": d["operator"],
                "status": rec["status"], "reason": rec["reason"],
                "api_calls": rec["api_calls"], "iterations": len(rec["iterations"]) - 1,
                "elapsed": rec["elapsed_seconds"],
            })
            print(f"-> [{cond}] {name}: {rec['status']} api={rec['api_calls']}", flush=True)

    out.mkdir(parents=True, exist_ok=True)
    with (out / "summary.csv").open("w", newline="", encoding="utf-8") as f:
        w = csv.DictWriter(f, fieldnames=list(rows[0].keys()))
        w.writeheader()
        w.writerows(rows)

    for cond in ("leaky", "real"):
        r = [x for x in rows if x["condition"] == cond]
        ok = sum(x["status"] == "PASS" for x in r)
        print(f"{cond:6s}: {ok}/{len(r)} PASS, api={sum(x['api_calls'] for x in r)}")


if __name__ == "__main__":
    main()
