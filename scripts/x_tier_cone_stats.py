"""How easy is it to find Tier X bugs without a model? (context for reading F1)

For each X pair: start from the failing outputs (`failing_outputs`, the same hint Agent C
gets), find the statement chunks that write that signal, then trace back to
the signals it reads. Recorded:
- `direct`   : the bug fragment directly writes one of the failing outputs;
- `cone`     : number of chunks in the backward cone of all failing outputs;
- `cone_frac`: fraction of statement lines inside the cone (pruning ratio);
- `n_stmt`   : number of statement chunks in the module.
The traversal uses names only (regex), so this is an estimate, not Agent A v3.

  python scripts/x_tier_cone_stats.py --tier X400 --pairs-file eval/f1_pairs.txt
"""

from __future__ import annotations

import argparse
import json
import re
import statistics as st
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT))

from tools.stitch import KEYWORDS, parse_module, tokens  # noqa: E402

ASSIGN_LHS = re.compile(r"([A-Za-z_]\w*)\s*(?:\[[^\]]*\]\s*)*(?:<=|(?<![=!<>])=(?!=)|\^=|\|=|&=|\+=|-=)")


def chunk_signals(text: str):
    writes = set(ASSIGN_LHS.findall(text)) - KEYWORDS
    reads = {t for k, t, _ in tokens(text) if k == "id" and t not in KEYWORDS}
    return writes, reads


def analyse(pdir: Path) -> dict:
    meta = json.loads((pdir / "meta.json").read_text(encoding="utf-8"))
    m = parse_module((pdir / "buggy.sv").read_text(encoding="utf-8"))
    stmts = [c for c in m.chunks if c.kind == "stmt"]
    sig = [chunk_signals("\n".join(m.chunk_text(c))) for c in stmts]
    lo, hi = meta["fragment"]
    bug = next(i for i, c in enumerate(stmts) if c.first <= lo <= c.last)
    failing = set(meta["failing_outputs"])
    direct = bool(sig[bug][0] & failing)
    frontier, seen_sig, cone = set(failing), set(), set()
    while frontier:
        s = frontier.pop()
        seen_sig.add(s)
        for i, (w, r) in enumerate(sig):
            if s in w and i not in cone:
                cone.add(i)
                frontier |= (r - w) - seen_sig
    lines = lambda idx: sum(stmts[i].last - stmts[i].first + 1 for i in idx)  # noqa: E731
    return {"pair": pdir.name, "direct": direct, "in_cone": bug in cone, "cone": len(cone), "n_stmt": len(stmts),
            "cone_frac": round(lines(cone) / max(1, lines(range(len(stmts)))), 3), "n_failing": len(failing)}


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument("--tier", default="X400")
    ap.add_argument("--pairs-file", default="eval/f1_pairs.txt")
    args = ap.parse_args()
    pairs = [l.strip() for l in (ROOT / args.pairs_file).read_text(encoding="utf-8").splitlines() if l.strip()]
    rows = [analyse(ROOT / "data" / "stitched" / args.tier / p) for p in pairs if (ROOT / "data" / "stitched" / args.tier / p / "meta.json").exists()]
    for r in rows:
        print(r)
    n = len(rows)
    print(f"\n{n} pairs: the bug directly writes a failing output {sum(r['direct'] for r in rows)}/{n}; "
          f"bug in the cone {sum(r['in_cone'] for r in rows)}/{n}; "
          f"median chunks in the cone {st.median(r['cone'] for r in rows)} of median {st.median(r['n_stmt'] for r in rows)}; "
          f"median cone line fraction {st.median(r['cone_frac'] for r in rows)}")


if __name__ == "__main__":
    main()
