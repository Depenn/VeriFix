"""Driver batch: jalankan Orchestrator (A->B->C + rollback + batas keras).

Dipakai untuk uji Minggu 6 dan persiapan GATE 2 (Minggu 7, 30 soal).

Contoh:
  python scripts/run_pipeline.py --pairs 3 --seed 42
  python scripts/run_pipeline.py --pair Prob012_xnorgate__logic_invert__L8
  ORCH_MAX_ITERS=5 ORCH_MAX_API_CALLS=15 python scripts/run_pipeline.py --pairs 5

Ringkasan CSV ditulis ke <out>/batch_summary.csv; tiap pasangan juga direkam
ke `results/orch_<name>.json`.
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


def resolve_path(value: str) -> Path:
    p = Path(value)
    return p if p.is_absolute() else ROOT / p


def pair_spec(name: str) -> dict:
    p = ROOT / "data" / "injected" / f"{name}.json"
    if not p.exists():
        raise SystemExit(f"pair not found: {p}")
    return json.loads(p.read_text(encoding="utf-8"))


def run_pair(orch: Orchestrator, name: str) -> dict:
    d = pair_spec(name)
    tb = resolve_path(d["testbench"])
    if not tb.exists():
        tb = ROOT / "Dataset" / "patched" / Path(d["testbench"]).name
    ref = ROOT / "Dataset" / "patched" / f"{d['problem']}_ref.sv"
    return orch.run(
        buggy=d["buggy"],
        tb_path=str(tb),
        ref_path=str(ref) if ref.exists() else None,
        # Spec asli soal, BUKAN d["description"] (itu deskripsi bug = kunci jawaban).
        spec=load_spec(d["problem"]),
        problem_id=d.get("problem", name),
        operator=d.get("operator", ""),
        bug_line=d.get("bug_line"),
        key=name,
    )


def main() -> None:
    ap = argparse.ArgumentParser(description="Jalankan VeriFix pipeline (A->B->C) pada pasangan bug")
    ap.add_argument("--pair", action="append", default=[], help="nama pasangan spesifik (bisa diulang)")
    ap.add_argument("--pairs", type=int, default=0, help="jumlah pasangan acak (ber-seed)")
    ap.add_argument("--seed", type=int, default=42)
    ap.add_argument("--out", default=str(ROOT / "results"))
    ap.add_argument("--work", default=str(ROOT / "work" / "orch"))
    args = ap.parse_args()

    all_pairs = sorted(p.name[:-5] for p in (ROOT / "data" / "injected").glob("*.json"))

    if args.pair:
        names = args.pair
    elif args.pairs > 0:
        rng = random.Random(args.seed)
        names = rng.sample(all_pairs, min(args.pairs, len(all_pairs)))
    else:
        names = all_pairs

    out_dir = Path(args.out)
    out_dir.mkdir(parents=True, exist_ok=True)
    orch = Orchestrator(results_dir=str(out_dir), work_dir=args.work)

    rows = []
    for name in names:
        print(f"\n===== {name} =====", flush=True)
        rec = run_pair(orch, name)
        rows.append({
            "pair": name,
            "status": rec["status"],
            "reason": rec["reason"],
            "passed": rec["passed"],
            "api_calls": rec["api_calls"],
            "iterations": len(rec["iterations"]),
            "rollbacks": rec["rollbacks"],
            "elapsed": rec["elapsed_seconds"],
        })
        print(f"-> {name}: {rec['status']} ({rec['reason']}) api={rec['api_calls']} iters={len(rec['iterations'])} rollback={rec['rollbacks']} {rec['elapsed_seconds']}s", flush=True)

    csv_path = out_dir / "batch_summary.csv"
    with csv_path.open("w", newline="", encoding="utf-8") as f:
        w = csv.DictWriter(f, fieldnames=list(rows[0].keys()) if rows else ["pair", "status"])
        w.writeheader()
        for r in rows:
            w.writerow(r)
    print(f"\nsummary -> {csv_path}")


if __name__ == "__main__":
    main()