"""Select 10 dev pairs to compare Agent B models (the removed v1 phase-8 record (see Documentation/ARCHIVE.md)).

Problems used by GATE 2 are dropped, so that model selection does not contaminate GATE 2 again.
Selection only looks at problem names and operators, stratified per operator, at most 1 per problem,
seed 42. Agent A ranks and run results are not used.

  python scripts/select_model_compare_pairs.py
"""

from __future__ import annotations

import csv
import random
from collections import Counter, defaultdict
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
PAIRS_CSV = ROOT / "eval" / "localizer_eval_pairs.csv"
GATE2 = ROOT / "eval" / "gate2_pairs.txt"
MANIFEST = ROOT / "eval" / "model_compare_pairs.txt"

N_PAIRS = 10
SEED = 42
SMOKE_PROBLEM = "Prob012_xnorgate"  # already used for the path smoke test


def allocate(counts: dict, n: int) -> dict:
    """Split seats proportionally per operator (largest remainder)."""
    total = sum(counts.values())
    seats = {op: c * n // total for op, c in counts.items()}
    by_remainder = sorted(counts, key=lambda op: (-(counts[op] * n / total - seats[op]), op))
    for op in by_remainder[: n - sum(seats.values())]:
        seats[op] += 1
    return seats


def main() -> None:
    gate2 = {line.strip().split("__")[0] for line in GATE2.read_text(encoding="utf-8").splitlines() if line.strip() and not line.startswith("#")}
    with PAIRS_CSV.open(encoding="utf-8", newline="") as f:
        pool = [r for r in csv.DictReader(f) if r["split"] == "dev" and r["problem"] not in gate2 and r["problem"] != SMOKE_PROBLEM]

    by_op = defaultdict(list)
    for r in sorted(pool, key=lambda r: r["pair"]):
        by_op[r["operator"]].append(r)
    seats = allocate({op: len(rows) for op, rows in by_op.items()}, N_PAIRS)

    rng = random.Random(SEED)
    chosen, used = [], set()
    for op in sorted(by_op):
        rows = by_op[op][:]
        rng.shuffle(rows)
        taken = 0
        for r in rows:
            if taken == seats[op]:
                break
            if r["problem"] not in used:
                used.add(r["problem"])
                chosen.append(r["pair"])
                taken += 1
        if taken != seats[op]:
            raise SystemExit(f"not enough problems for operator {op}")

    MANIFEST.write_text("\n".join(sorted(chosen)) + "\n", encoding="utf-8", newline="\n")
    print(f"pool {len(pool)} pairs, {len({r['problem'] for r in pool})} problems; seats {seats}")
    print(Counter(p.split("__")[1] for p in chosen))
    print("\n".join(sorted(chosen)))


if __name__ == "__main__":
    main()
