"""F2 final judge completion criterion (Blueprint v3 §7 F2).

1. Correct code vs correct code: EQUIVALENT or UNKNOWN for 156 problems (0 DIFFERENT),
   and the fresh stimulus passes.
2. 737 broken files: none may be EQUIVALENT. Any EQUIVALENT is printed so it can be
   checked one by one (a bug in the tool, or a mutation that really does not change
   behaviour).
3. Same for Tier X400 (`data/stitched/X400`).
Output: `results/f2_judge_selfcheck.json`.

  python scripts/f2_judge_selfcheck.py [--skip-pairs] [--workers 8]
"""

from __future__ import annotations

import argparse
import json
import sys
import tempfile
from collections import Counter
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT))

from src.final_judge import VERDICT_EQUIVALENT, VERDICT_UNKNOWN, formal_equiv, fresh_stimulus  # noqa: E402
from tools.stitch import parse_module  # noqa: E402


def as_top(ref: str) -> str:
    return ref.replace("module RefModule", "module TopModule", 1)


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument("--workers", type=int, default=8)
    ap.add_argument("--skip-pairs", action="store_true")
    args = ap.parse_args()
    out = {}
    pool = ThreadPoolExecutor(args.workers)

    refs = sorted((ROOT / "Dataset" / "patched").glob("Prob*_ref.sv"))
    texts = {p.name[:-7]: p.read_text(encoding="utf-8") for p in refs}

    def ref_self(item):
        prob, t = item
        f = formal_equiv(t, as_top(t))
        with tempfile.TemporaryDirectory() as d:
            fr = fresh_stimulus(t, as_top(t), Path(d))
        return prob, f.verdict, f.detail, fr["ok"]

    r1 = list(pool.map(ref_self, texts.items()))
    c1 = Counter(v for _, v, _, _ in r1)
    out["ref_vs_ref"] = {"counts": dict(c1), "fresh_fail": [p for p, _, _, ok in r1 if not ok],
                         "not_equivalent": {p: [v, d] for p, v, d, _ in r1 if v != VERDICT_EQUIVALENT}}
    print("ref vs ref:", dict(c1), "fresh fail:", out["ref_vs_ref"]["fresh_fail"], flush=True)

    if not args.skip_pairs:
        pairs = sorted((ROOT / "data" / "injected").glob("*.json"))

        def pair_bug(p):
            d = json.loads(p.read_text(encoding="utf-8"))
            f = formal_equiv(texts[d["problem"]], d["buggy"])
            return p.stem, d["operator"], f.verdict, f.detail

        r2 = list(pool.map(pair_bug, pairs))
        c2 = Counter(v for _, _, v, _ in r2)
        by_op = {}
        for _, op, v, _ in r2:
            by_op.setdefault(op, Counter())[v] += 1
        out["buggy_vs_ref"] = {"counts": dict(c2), "by_operator": {k: dict(v) for k, v in by_op.items()},
                               "equivalent": [n for n, _, v, _ in r2 if v == VERDICT_EQUIVALENT],
                               "unknown": {n: d for n, _, v, d in r2 if v == VERDICT_UNKNOWN}}
        print("buggy vs ref:", dict(c2), flush=True)
        print("  EQUIVALENT:", out["buggy_vs_ref"]["equivalent"], flush=True)

    xdirs = sorted(p for p in (ROOT / "data" / "stitched" / "X400").glob("*") if (p / "meta.json").exists())

    def x_check(pdir):
        ref = (pdir / "ref.sv").read_text(encoding="utf-8")
        top = (pdir / "buggy.sv").read_text(encoding="utf-8")
        a, b = formal_equiv(ref, as_top(ref)), formal_equiv(ref, top)
        return pdir.name, a.verdict, b.verdict, a.seconds, b.seconds, b.detail

    r3 = list(pool.map(x_check, xdirs))
    out["x400"] = {"ref_vs_ref": dict(Counter(a for _, a, _, _, _, _ in r3)),
                   "buggy_vs_ref": dict(Counter(b for _, _, b, _, _, _ in r3)),
                   "max_seconds": max((max(s1, s2) for *_, s1, s2, _ in r3), default=0),
                   "rows": [{"pair": n, "ref": a, "buggy": b, "detail": d} for n, a, b, _, _, d in r3]}
    print("X400 ref vs ref:", out["x400"]["ref_vs_ref"], "buggy vs ref:", out["x400"]["buggy_vs_ref"], "max s:", out["x400"]["max_seconds"], flush=True)

    (ROOT / "results" / "f2_judge_selfcheck.json").write_text(json.dumps(out, indent=2), encoding="utf-8")


if __name__ == "__main__":
    main()
