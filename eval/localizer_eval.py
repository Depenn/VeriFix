"""Ukur akurasi lokalisasi Agent A di seluruh dataset pasangan bug.

Ground truth = `bug_line` di tiap `data/injected/*.json` (baris yang
disuntik bug oleh mesin mutasi). Untuk tiap pasangan, jalankan Localizer
dan cari peringkat baris ground-truth di keluaran.

Metrik:
  found  : baris GT ada di daftar kandidat (top-k)
  top-1  : GT di peringkat 1
  top-3  : GT di peringkat <= 3
  MRR    : mean reciprocal rank (1/rank), dirata-rata atas semua pasangan

Keluaran:
  eval/localizer_eval_pairs.csv   - satu baris per pasangan
  eval/localizer_eval_summary.txt - ringkasan manusiawi
"""

from __future__ import annotations

import csv
import json
import sys
from collections import defaultdict
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent.parent / "src"))

from agent_a_localizer import Localizer  # noqa: E402

ROOT = Path(__file__).resolve().parent.parent
DATA = ROOT / "data" / "injected"
OUT_DIR = ROOT / "eval"
TOPK = 10


def rank_of(suspects, bug_line: int) -> int:
    """Peringkat 1-based baris bug di keluaran localizer, 0 kalau tidak ada."""
    for i, s in enumerate(suspects, 1):
        if s.line == bug_line:
            return i
    return 0


def best_rule(suspects, bug_line: int) -> str:
    for s in suspects:
        if s.line == bug_line:
            return s.rule
    return ""


def main() -> None:
    loc = Localizer(topk=TOPK)
    rows = []
    for j in sorted(DATA.glob("*.json")):
        rec = json.loads(j.read_text(encoding="utf-8"))
        bug_line = int(rec["bug_line"])
        suspects = loc.localize_text(rec["buggy"])
        rk = rank_of(suspects, bug_line)
        rows.append(
            {
                "pair": j.stem,
                "problem": rec["problem"],
                "operator": rec["operator"],
                "bug_line": bug_line,
                "rank": rk,
                "found": int(rk > 0),
                "top1": int(rk == 1),
                "top3": int(0 < rk <= 3),
                "rule": best_rule(suspects, bug_line),
                "n_suspects": len(suspects),
            }
        )

    n = len(rows)
    found = sum(r["found"] for r in rows)
    top1 = sum(r["top1"] for r in rows)
    top3 = sum(r["top3"] for r in rows)
    mrr = sum((1.0 / r["rank"]) for r in rows if r["rank"]) / n if n else 0.0

    # rincian per operator
    per_op: dict[str, list[int]] = defaultdict(list)
    for r in rows:
        per_op[r["operator"]].append(r)
    op_stats = []
    for op, rs in sorted(per_op.items()):
        k = len(rs)
        f = sum(x["found"] for x in rs)
        t1 = sum(x["top1"] for x in rs)
        t3 = sum(x["top3"] for x in rs)
        m = sum((1.0 / x["rank"]) for x in rs if x["rank"]) / k
        op_stats.append((op, k, f, t1, t3, m))

    OUT_DIR.mkdir(parents=True, exist_ok=True)
    csvp = OUT_DIR / "localizer_eval_pairs.csv"
    with csvp.open("w", newline="", encoding="utf-8") as fh:
        w = csv.DictWriter(fh, fieldnames=list(rows[0].keys()))
        w.writeheader()
        w.writerows(rows)

    lines = []
    lines.append(f"dataset          : {DATA}")
    lines.append(f"pasangan bug     : {n}")
    lines.append(f"top-k            : {TOPK}")
    lines.append("")
    lines.append(f"found (top-{TOPK})   : {found}/{n}  ({found/n*100:.1f}%)")
    lines.append(f"top-1            : {top1}/{n}  ({top1/n*100:.1f}%)")
    lines.append(f"top-3            : {top3}/{n}  ({top3/n*100:.1f}%)")
    lines.append(f"MRR              : {mrr:.3f}")
    lines.append("")
    lines.append("per operator (found top-k | top-1 | top-3 | MRR):")
    for op, k, f, t1, t3, m in op_stats:
        lines.append(f"  {op:<26} n={k:<4} found={f:<4} top1={t1:<4} top3={t3:<4} mrr={m:.3f}")

    sump = OUT_DIR / "localizer_eval_summary.txt"
    sump.write_text("\n".join(lines) + "\n", encoding="utf-8")
    print("\n".join(lines))


if __name__ == "__main__":
    main()
