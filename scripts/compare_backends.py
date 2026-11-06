"""Bandingkan dua backend Agent B pada satu pasangan bug: HTTP (Zen API) vs CLI.

Dipakai di Minggu 5 untuk memutuskan jalur panggilan model yang benar.
Menjalankan Agent A -> Agent B -> Agent C dan mencatat:
  - guard_ok / changed_lines / attempts / cached
  - error (kalau ada)  -> inilah yang jadi temuan penting
  - status validasi Agent C

Backend HTTP memakai SDK `openai` ke ZEN_BASE_URL (default Zen) + ZEN_API_KEY.
Backend CLI memanggil `opencode run` dengan agent read-only (lihat Fixer).

Jalankan:  python scripts/compare_backends.py [--pair NAMA_JSON] [--out DIR]
"""

from __future__ import annotations

import argparse
import json
import sys
import time
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT))

from src.agent_a_localizer import Localizer  # noqa: E402
from src.agent_b_fixer import Fixer  # noqa: E402
from src.agent_c_validator import Validator  # noqa: E402
from src.spec import load_spec  # noqa: E402

DEFAULT_PAIR = "Prob012_xnorgate__logic_invert__L8"


def _resolve(value: str) -> Path:
    p = Path(value)
    return p if p.is_absolute() else ROOT / p


def run_pair(pair: str, backend: str, out_dir: Path) -> dict:
    data = json.loads((ROOT / "data" / "injected" / f"{pair}.json").read_text(encoding="utf-8"))
    buggy = data["buggy"]

    scratch = ROOT / "work" / "compare" / backend
    scratch.mkdir(parents=True, exist_ok=True)
    buggy_p = scratch / "buggy.v"
    buggy_p.write_text(buggy, encoding="utf-8")

    suspects = Localizer().localize(buggy_p)

    fixer = Fixer(results_dir=str(out_dir), backend=backend)
    t0 = time.time()
    r1 = fixer.fix(buggy, suspects, spec=load_spec(data["problem"]))
    dt = time.time() - t0

    rec = {
        "backend": backend,
        "agent": fixer.agent,
        "model": fixer.model,
        "suspects": [(s.line, s.rule) for s in suspects],
        "guard_ok": r1.guard_ok,
        "cached": r1.cached,
        "attempts": r1.attempts,
        "changed_lines": r1.changed_lines,
        "guard_violation": r1.guard_violation,
        "error": r1.error,
        "seconds": round(dt, 2),
        "status": None,
    }

    if r1.candidate:
        cand = scratch / "candidate.v"
        cand.write_text(r1.candidate, encoding="utf-8")
        tb = _resolve(data["testbench"])
        if not tb.exists():
            tb = ROOT / "Dataset" / "patched" / Path(data["testbench"]).name
        ref = ROOT / "Dataset" / "patched" / f"{data['problem']}_ref.sv"
        v = Validator(workdir=scratch / "sim")
        res = v.validate(str(cand), str(tb), ref_v_path=str(ref) if ref.exists() else None)
        rec["status"] = res.status
        rec["trace"] = res.trace_lines

        # replay: panggilan kedua harus kena cache (0 kuota)
        r2 = fixer.fix(buggy, suspects, spec=load_spec(data["problem"]))
        rec["replay_cached"] = r2.cached

    return rec


def main() -> None:
    ap = argparse.ArgumentParser(description="Bandingkan backend HTTP vs CLI untuk Agent B")
    ap.add_argument("--pair", default=DEFAULT_PAIR)
    ap.add_argument("--out", default=str(ROOT / "results"))
    args = ap.parse_args()

    records = []
    for backend in ("http", "cli"):
        out_dir = Path(args.out) / f"compare_{backend}"
        out_dir.mkdir(parents=True, exist_ok=True)
        print(f"== backend={backend} ==", flush=True)
        rec = run_pair(args.pair, backend, out_dir)
        records.append(rec)
        print(json.dumps(rec, ensure_ascii=False, indent=2), flush=True)

    print("\n== RINGKASAN ==", flush=True)
    for r in records:
        print(
            f"{r['backend']:>4} | agent={r['agent']:<10} | error={r['error']} "
            f"| guard_ok={r['guard_ok']} | status={r['status']} | cached={r.get('replay_cached')}",
            flush=True,
        )


if __name__ == "__main__":
    main()
