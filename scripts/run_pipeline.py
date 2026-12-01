"""Batch driver: run the Orchestrator (A->B->C + rollback + hard limits).

Used for the Week 6 test and the GATE 2 preparation (Week 7, 30 problems).

Example:
  python scripts/run_pipeline.py --pairs 3 --seed 42
  python scripts/run_pipeline.py --pair Prob012_xnorgate__logic_invert__L8
  ORCH_MAX_ITERS=5 ORCH_MAX_API_CALLS=15 python scripts/run_pipeline.py --pairs 5

The CSV summary is written to <out>/batch_summary.csv (updated after each pair
finishes); each pair is also recorded in `<out>/orch_<name>.json`.

For official runs (GATE 2, phase 8-9) use a new `--out` folder and a sample from
a file, so that the replay cache and records do not get mixed with older runs:
  python scripts/run_pipeline.py --pairs-file eval/gate2_pairs.txt --out results/gate2 --work work/gate2

If the AI service goes down in the middle of a batch, the batch stops with exit code 3.
Continue with the same command plus `--resume`.
"""

from __future__ import annotations

import argparse
import csv
import json
import random
import sys
import traceback
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT))

from src.official_run import check_official_backend  # noqa: E402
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
        # Real problem spec, NOT d["description"] (that is the bug description = answer key).
        spec=load_spec(d["problem"]),
        problem_id=d.get("problem", name),
        operator=d.get("operator", ""),
        bug_line=d.get("bug_line"),
        key=name,
    )


def read_manifest(path: Path) -> list:
    """Pair names, one per line; blank lines and `#` comments are skipped."""
    out = []
    for line in path.read_text(encoding="utf-8").splitlines():
        line = line.split("#", 1)[0].strip()
        if line:
            out.append(line)
    return out


def load_done_rows(csv_path: Path) -> list:
    """CSV rows that are already final, for --resume.

    ERROR and `api_unavailable` are not considered done, so they are retried.
    """
    if not csv_path.exists():
        return []
    with csv_path.open(encoding="utf-8", newline="") as f:
        rows = list(csv.DictReader(f))
    done = [r for r in rows if r.get("status") != "ERROR" and r.get("reason") != "api_unavailable"]
    for r in done:
        r["passed"] = r.get("passed") == "True"
    return done


def main() -> None:
    ap = argparse.ArgumentParser(description="Jalankan VeriFix pipeline (A->B->C) pada pasangan bug")
    ap.add_argument("--pair", action="append", default=[], help="nama pasangan spesifik (bisa diulang)")
    ap.add_argument("--pairs", type=int, default=0, help="jumlah pasangan acak (ber-seed)")
    ap.add_argument("--pairs-file", default="", help="berkas daftar pasangan (satu nama per baris)")
    ap.add_argument("--resume", action="store_true", help="skip pairs already final in batch_summary.csv")
    ap.add_argument("--seed", type=int, default=42)
    ap.add_argument("--out", default=str(ROOT / "results"))
    ap.add_argument("--work", default=str(ROOT / "work" / "orch"))
    ap.add_argument("--no-agent-a", action="store_true", help="fase 9: semua baris kode jadi baris curiga, satu ronde")
    args = ap.parse_args()

    all_pairs = sorted(p.name[:-5] for p in (ROOT / "data" / "injected").glob("*.json"))

    if args.pair:
        names = args.pair
    elif args.pairs_file:
        names = read_manifest(resolve_path(args.pairs_file))
    elif args.pairs > 0:
        rng = random.Random(args.seed)
        names = rng.sample(all_pairs, min(args.pairs, len(all_pairs)))
    else:
        names = all_pairs

    out_dir = Path(args.out)
    check_official_backend(out_dir)
    out_dir.mkdir(parents=True, exist_ok=True)
    orch = Orchestrator(results_dir=str(out_dir), work_dir=args.work, **({"use_localizer": False} if args.no_agent_a else {}))

    csv_path = out_dir / "batch_summary.csv"
    rows = load_done_rows(csv_path) if args.resume else []
    done = {r["pair"] for r in rows}
    if done:
        print(f"--resume: {len(done)} pasangan sudah selesai, dilewati", flush=True)
    for name in names:
        if name in done:
            continue
        print(f"\n===== {name} =====", flush=True)
        d = pair_spec(name)
        row = {"pair": name, "operator": d.get("operator", ""), "bug_line": d.get("bug_line")}
        try:
            rec = run_pair(orch, name)
        except Exception as e:  # one failing pair must not stop the batch
            traceback.print_exc()
            row.update({"status": "ERROR", "reason": f"{type(e).__name__}: {e}"[:200], "passed": False})
            rows.append(row)
            _write_csv(csv_path, rows)
            print(f"-> {name}: ERROR {row['reason']}", flush=True)
            continue
        # Rank of the real bug line in the Agent A suspect list of iteration 1. Only
        # for later analysis; never sent to the pipeline.
        sus = next((it.get("suspects") or [] for it in rec["iterations"] if it["iter"] == 1), [])
        bl = d.get("bug_line")
        row.update({
            "status": rec["status"],
            "reason": rec["reason"],
            "passed": rec["passed"],
            "api_calls": rec["api_calls"],
            "iterations": len(rec["iterations"]) - 1,  # without baseline
            "rollbacks": rec["rollbacks"],
            "elapsed": rec["elapsed_seconds"],
            # Without Agent A the list is ordered by line number, so "rank" is meaningless.
            "bug_rank_A": "" if args.no_agent_a else ((sus.index(bl) + 1) if bl in sus else 0),
            "changed_lines": " ".join(str(x) for x in rec.get("best_changed_lines") or []),
            "escalated": rec.get("escalated", False),
            "pass_round": rec.get("pass_round") or "",
            "infra_errors": rec.get("infra_errors", 0),
        })
        rows.append(row)
        _write_csv(csv_path, rows)
        print(f"-> {name}: {rec['status']} ({rec['reason']}) api={rec['api_calls']} iters={row['iterations']} rollback={rec['rollbacks']} {rec['elapsed_seconds']}s", flush=True)
        if rec["reason"] == "api_unavailable":
            print("\nAI service unavailable; batch stopped. Resume later with --resume.", flush=True)
            sys.exit(3)

    n_pass = sum(1 for r in rows if r.get("passed"))
    print(f"\nPASS {n_pass}/{len(rows)}   summary -> {csv_path}")


FIELDS = ["pair", "operator", "bug_line", "status", "reason", "passed", "api_calls",
          "iterations", "rollbacks", "elapsed", "bug_rank_A", "changed_lines",
          "escalated", "pass_round", "infra_errors"]


def _write_csv(path: Path, rows: list) -> None:
    """Rewritten after each pair finishes, so an interrupted batch still has results."""
    with path.open("w", newline="", encoding="utf-8") as f:
        w = csv.DictWriter(f, fieldnames=FIELDS, extrasaction="ignore")
        w.writeheader()
        w.writerows(rows)


if __name__ == "__main__":
    main()
