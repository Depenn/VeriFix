"""Select pairs for the F4 ladder test (Documentation/F4/Plan.md). Deterministic.

- Source: `data/stitched/X400_tune` (dev, Prob001-127), only those that pass 4 checks.
- Never used before for repair (F1, F1 extension, reserve, K3 dev).
- Two strata based on frozen Agent A v3 Top-1 in `eval/agent_a_v3_tune_eval.json`:
  `meleset` (miss: rank-1 fragment does not contain the bug) and `kena` (hit). The stratum is set with
  `bug_line` (answer key) ONLY for selection; it never enters the prompt.
- 20 per stratum, at most 2 pairs per problem across the whole sample, seed 20261126.

  python scripts/select_f4_pairs.py > eval/f4_pairs.txt
"""

from __future__ import annotations

import json
import random
from collections import Counter
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
SEED, PER_STRATUM, PER_PROBLEM = 20261126, 20, 2
USED = ["eval/f1_pairs.txt", "eval/f1_ext_pairs.txt", "eval/f1_reserve.txt", "eval/k3_dev_pairs.txt"]


def read_list(p: str):
    return {l.split("#")[0].strip() for l in (ROOT / p).read_text(encoding="utf-8").splitlines() if l.split("#")[0].strip()}


def main() -> None:
    man = json.loads((ROOT / "data/stitched/X400_tune/manifest.json").read_text(encoding="utf-8"))
    ok = {p["pair"] for p in man["pairs"] if p["ok"] and all(p["checks"].values())}
    used = set().union(*(read_list(u) for u in USED))
    rows = json.loads((ROOT / "eval/agent_a_v3_tune_eval.json").read_text(encoding="utf-8"))["rows"]
    rows = sorted((r for r in rows if r["pair"] in ok and r["pair"] not in used), key=lambda r: r["pair"])
    strata = {"meleset": [r for r in rows if r["v3"]["top1"] < 1], "kena": [r for r in rows if r["v3"]["top1"] >= 1]}
    rng = random.Random(SEED)
    per_problem: Counter = Counter()
    out = []
    for name in ("meleset", "kena"):  # scarce stratum first, so the per-problem cap does not exhaust it
        pool = list(strata[name])
        rng.shuffle(pool)
        k = 0
        for r in pool:
            prob = r["pair"].split("__")[0]
            if k == PER_STRATUM or per_problem[prob] >= PER_PROBLEM:
                continue
            per_problem[prob] += 1
            out.append((name, r))
            k += 1
    print(f"# F4 ladder: {len(out)} X400_tune dev pairs, seed {SEED}, {PER_STRATUM}/stratum, max {PER_PROBLEM}/problem")
    print(f"# candidates: meleset {len(strata['meleset'])}, kena {len(strata['kena'])} (after dropping {len(used)} already used)")
    for name, r in out:
        print(f"{r['pair']}  # {name} {r['operator']}")


if __name__ == "__main__":
    main()
