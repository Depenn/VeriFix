"""Select the GATE 2 sample deterministically (rule: the removed v1 GATE 2 plan (see Documentation/ARCHIVE.md) §3).

Writes two files:
  eval/gate2_pairs.txt         30 dev pairs, 30 different problems, stratified per operator
  eval/gate2_stress_pairs.txt  all dev pairs whose bug line is out of the guard's reach

`bug_line` is used only here and during analysis, never sent to the pipeline.

  python scripts/select_gate2_pairs.py
"""

from __future__ import annotations

import json
import random
import re
import sys
from collections import defaultdict
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT))

from src.agent_a_localizer import Localizer  # noqa: E402

DATA = ROOT / "data" / "injected"
DEV_MAX = 127  # same as eval/localizer_eval.py
N_MAIN = 30
SEED = 42
SMALL_OPERATOR_MAX = 20  # operators with <= this many pairs get exactly 1 seat


def load_dev() -> list:
    rows = []
    for p in sorted(DATA.glob("*.json")):
        d = json.loads(p.read_text(encoding="utf-8"))
        if int(re.match(r"Prob(\d+)", d["problem"]).group(1)) <= DEV_MAX:
            rows.append({"name": p.stem, "problem": d["problem"], "operator": d["operator"],
                         "bug_line": d["bug_line"], "buggy": d["buggy"]})
    return rows


def allocate(counts: dict, n: int) -> dict:
    """Small operators get 1 seat, the rest is split proportionally (largest remainder)."""
    seats = {op: 1 for op, c in counts.items() if c <= SMALL_OPERATOR_MAX}
    big = {op: c for op, c in counts.items() if c > SMALL_OPERATOR_MAX}
    left = n - len(seats)
    total = sum(big.values())
    quota = {op: c * left / total for op, c in big.items()}
    base = {op: int(q) for op, q in quota.items()}
    by_remainder = sorted(big, key=lambda op: (-(quota[op] - base[op]), op))
    for op in by_remainder[: left - sum(base.values())]:
        base[op] += 1
    seats.update(base)
    return seats


def select_main(rows: list, n: int = N_MAIN, seed: int = SEED) -> list:
    by_op = defaultdict(list)
    for r in rows:
        by_op[r["operator"]].append(r)
    seats = allocate({op: len(v) for op, v in by_op.items()}, n)
    rng = random.Random(seed)
    used, chosen = set(), []
    # Smallest operators first, so big operators do not take all their problems early.
    for op in sorted(seats, key=lambda o: (len(by_op[o]), o)):
        pool = sorted(by_op[op], key=lambda r: r["name"])
        rng.shuffle(pool)
        picked = 0
        for r in pool:
            if picked == seats[op]:
                break
            if r["problem"] not in used:
                used.add(r["problem"])
                chosen.append(r)
                picked += 1
        if picked < seats[op]:
            raise RuntimeError(f"operator {op}: hanya dapat {picked}/{seats[op]} soal berbeda")
    return sorted(chosen, key=lambda r: r["name"])


def out_of_guard_reach(rows: list, tol: int = 1) -> list:
    loc = Localizer()
    out = []
    for r in rows:
        lines = [s.line for s in loc.localize_text(r["buggy"])]
        if not any(abs(r["bug_line"] - x) <= tol for x in lines):
            out.append(r)
    return out


def write_manifest(path: Path, header: list, rows: list) -> None:
    body = [f"# {h}" for h in header] + [r["name"] for r in rows]
    path.write_text("\n".join(body) + "\n", encoding="utf-8")


def main() -> None:
    rows = load_dev()
    main_set = select_main(rows)
    stress = out_of_guard_reach(rows)
    write_manifest(
        ROOT / "eval" / "gate2_pairs.txt",
        [f"Sampel utama GATE 2. Dibuat scripts/select_gate2_pairs.py, seed {SEED}.",
         "Dev split. The PASS rate here is optimistic; do not quote it as accuracy."],
        main_set,
    )
    write_manifest(
        ROOT / "eval" / "gate2_stress_pairs.txt",
        ["GATE 2 stress sample: bug line outside guard reach in round 1.",
         "Menguji rollback + riwayat + eskalasi. Jangan digabung dengan sampel utama."],
        stress,
    )
    ops = defaultdict(int)
    for r in main_set:
        ops[r["operator"]] += 1
    print(f"utama: {len(main_set)} pasangan, {len({r['problem'] for r in main_set})} soal, operator {dict(sorted(ops.items()))}")
    print(f"stres: {len(stress)} pasangan: {[r['name'] for r in stress]}")


if __name__ == "__main__":
    main()
