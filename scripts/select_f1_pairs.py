"""Select dev pairs for the F1 "null experiment" (Blueprint v3 §7, F1).

Rules (written before the run):
- Pool: dev split (Prob001-127), specs in the standard format (the "debug" problems Prob062 and
  Prob123 are dropped because their spec contains code). GATE 2 problems, model comparison
  problems (10 Nov and 25 Nov), and Prob012 (path smoke test) are dropped, so that model
  selection and old runs do not help determine F1.
- Stratified per operator (largest remainder), at most 1 pair per problem, seed 42.
  Only problem names and operators are looked at; Agent A ranks and run results are not.
- `eval/f1_pairs.txt`: 20 main pairs.
- `eval/f1_reserve.txt`: 28 reserve pairs (other problems), seeded random order.
  If a main pair fails one of the Tier X checks (§5.2), it is replaced by the
  first reserve pair that passes with the same operator, or if there is none, the
  first reserve pair that passes. Replacements are recorded.
- All 48 pairs are built at X400; F1 completion criterion = at least 40 pass.

  python scripts/select_f1_pairs.py
"""

from __future__ import annotations

import csv
import random
from collections import Counter, defaultdict
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
PAIRS_CSV = ROOT / "eval" / "localizer_eval_pairs.csv"
EXCLUDE_FILES = [ROOT / "eval" / "gate2_pairs.txt", ROOT / "eval" / "model_compare_pairs.txt"]
EXCLUDE_PROBLEMS = {"Prob012_xnorgate", "Prob062_bugs_mux2", "Prob123_bugs_addsubz"}
MAIN = ROOT / "eval" / "f1_pairs.txt"
RESERVE = ROOT / "eval" / "f1_reserve.txt"
N_MAIN, N_RESERVE, SEED = 20, 28, 42


def allocate(counts: dict, n: int) -> dict:
    total = sum(counts.values())
    seats = {op: c * n // total for op, c in counts.items()}
    by_remainder = sorted(counts, key=lambda op: (-(counts[op] * n / total - seats[op]), op))
    for op in by_remainder[: n - sum(seats.values())]:
        seats[op] += 1
    return seats


def stratified(pool: list, n: int, rng: random.Random, used: set) -> list:
    by_op = defaultdict(list)
    for r in sorted(pool, key=lambda r: r["pair"]):
        if r["problem"] not in used:
            by_op[r["operator"]].append(r)
    seats = allocate({op: len(v) for op, v in by_op.items()}, n)
    chosen = []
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
    return chosen


def main() -> None:
    excluded = set(EXCLUDE_PROBLEMS)
    for f in EXCLUDE_FILES:
        excluded |= {l.strip().split("__")[0] for l in f.read_text(encoding="utf-8").splitlines() if l.strip() and not l.startswith("#")}
    with PAIRS_CSV.open(encoding="utf-8", newline="") as f:
        pool = [r for r in csv.DictReader(f) if r["split"] == "dev" and r["problem"] not in excluded]
    rng = random.Random(SEED)
    used: set = set()
    main_pairs = sorted(stratified(pool, N_MAIN, rng, used))
    reserve = stratified(pool, N_RESERVE, rng, used)
    rng.shuffle(reserve)
    MAIN.write_text("\n".join(main_pairs) + "\n", encoding="utf-8", newline="\n")
    RESERVE.write_text("\n".join(reserve) + "\n", encoding="utf-8", newline="\n")
    print(f"pool {len(pool)} pairs, {len({r['problem'] for r in pool})} problems")
    print("main", len(main_pairs), Counter(p.split("__")[1] for p in main_pairs))
    print("cadangan", len(reserve), Counter(p.split("__")[1] for p in reserve))


if __name__ == "__main__":
    main()
