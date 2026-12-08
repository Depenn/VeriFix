"""Measure Agent A localization accuracy over the whole bug-pair dataset.

Ground truth = `bug_line` in each `data/injected/*.json` (the line where
the mutation engine injected the bug). For each pair, run the Localizer
and find the rank of the ground-truth line in its output.

Metrics:
  found  : the GT line is in the candidate list (top-k)
  top-1  : GT at rank 1
  top-3  : GT at rank <= 3
  MRR    : mean reciprocal rank (1/rank), averaged over all pairs

So that the numbers are honest (see VERIFIX-FACTS.md §6), the results are also split:

  dev split     : Prob001-Prob127. The Agent A rule scores are calibrated here
                  (docstring agent_a_localizer.py: 62/62 if_negate, 63/106
                  case_value, 12/12 width_truncate = contents of the 460-pair dataset).
  heldout split : Prob128-Prob156. Never seen while the rules were written.
                  This is the number reported as Agent A accuracy.

  random baseline : expected value if a line were picked at random from the code lines in
                  the module body (analytical, no random seed).
  without operator-tailored rules : Agent A with the rules that match the specific shape of
                  one mutation operator (TAILORED_RULES) turned off.
                  The difference = how much the accuracy depends on
                  knowledge of the injected bug type.

Output:
  eval/localizer_eval_pairs.csv   - one row per pair
  eval/localizer_eval_summary.txt - human-readable summary
"""

from __future__ import annotations

import csv
import json
import re
import sys
from collections import defaultdict
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent.parent / "src"))

from agent_a_localizer import Localizer, unique_by_line  # noqa: E402

ROOT = Path(__file__).resolve().parent.parent
DATA = ROOT / "data" / "injected"
OUT_DIR = ROOT / "eval"
TOPK = 10

# Split boundary: problems <= DEV_MAX were used when the Agent A rules were written.
DEV_MAX = 127

# Rules that match the result shape of one specific mutation operator.
# The other rules (A1/A2 blocking vs nonblocking, A4, header always/case,
# generic assign/if/expression) are general Verilog lint checks.
TAILORED_RULES = {
    "IFNEG": "if_negate",        # if (!...)
    "NEG_RHS": "logic_invert",   # assign ... = ~(...)
    "A5dup": "case_value",       # duplicate case label
    "A5v": "case_value",         # case label value
    "CMP": "cmp_flip",           # comparison operator
    "WIDTH": "width_truncate",   # binary literal one bit short
    "INITv": "initial_value",    # value in an initial block
    "SENS1": "sens_drop",        # always @(single signal)
}

_SKIP_LINE = re.compile(r"^\s*(//.*)?$|^\s*(end|endcase|endmodule|begin|else)\b\s*(//.*)?$")


def split_of(problem: str) -> str:
    n = int(re.match(r"Prob(\d+)", problem).group(1))
    return "dev" if n <= DEV_MAX else "heldout"


def code_lines(text: str) -> list[int]:
    """Code lines in the module body (after the port list), for the random baseline."""
    lines = text.splitlines()
    start = 0
    for i, l in enumerate(lines):
        if re.search(r"\)\s*;", l):
            start = i + 1
            break
    return [i + 1 for i in range(start, len(lines)) if not _SKIP_LINE.match(lines[i])]


def rank_of(suspects, bug_line: int) -> int:
    """1-based rank of the bug line in the localizer output, 0 if it is absent."""
    for i, s in enumerate(suspects, 1):
        if s.line == bug_line:
            return i
    return 0


def best_rule(suspects, bug_line: int) -> str:
    for s in suspects:
        if s.line == bug_line:
            return s.rule
    return ""


def metrics(rows, rank_key="rank") -> dict:
    n = len(rows)
    if not n:
        return {"n": 0, "found": 0, "top1": 0, "top3": 0, "mrr": 0.0}
    rk = [r[rank_key] for r in rows]
    return {
        "n": n,
        "found": sum(1 for x in rk if x > 0),
        "top1": sum(1 for x in rk if x == 1),
        "top3": sum(1 for x in rk if 0 < x <= 3),
        "mrr": sum(1.0 / x for x in rk if x) / n,
    }


def random_baseline(rows) -> dict:
    """Expected Top-1/Top-3/MRR for a random ordering of the code lines."""
    n = len(rows)
    t1 = t3 = mrr = 0.0
    for r in rows:
        k = r["n_code_lines"]
        t1 += 1 / k
        t3 += min(3, k) / k
        mrr += sum(1 / i for i in range(1, k + 1)) / k
    return {"n": n, "top1": t1, "top3": t3, "mrr": mrr / n if n else 0.0}


def fmt(name: str, m: dict) -> str:
    n = m["n"]
    if not n:
        return f"  {name:<34} n=0"
    return (
        f"  {name:<34} n={n:<4} top1={m['top1'] / n * 100:5.1f}%  "
        f"top3={m['top3'] / n * 100:5.1f}%  mrr={m['mrr']:.3f}"
    )


def main() -> None:
    loc = Localizer(topk=TOPK)
    loc_all = Localizer(topk=10_000)
    rows = []
    for j in sorted(DATA.glob("*.json")):
        rec = json.loads(j.read_text(encoding="utf-8"))
        bug_line = int(rec["bug_line"])
        suspects = loc.localize_text(rec["buggy"])
        rk = rank_of(suspects, bug_line)
        # Filter the tailored rules FIRST, then merge per line: the other way round,
        # lines that also match a generic rule would disappear too (unfair).
        raw = loc_all.localize_text(rec["buggy"], unique_lines=False)
        generic = unique_by_line([s for s in raw if s.rule not in TAILORED_RULES])[:TOPK]
        cl = code_lines(rec["buggy"])
        rows.append(
            {
                "pair": j.stem,
                "problem": rec["problem"],
                "split": split_of(rec["problem"]),
                "operator": rec["operator"],
                "bug_line": bug_line,
                "rank": rk,
                "found": int(rk > 0),
                "top1": int(rk == 1),
                "top3": int(0 < rk <= 3),
                "rule": best_rule(suspects, bug_line),
                "n_suspects": len(suspects),
                "rank_generic": rank_of(generic, bug_line),
                "n_code_lines": max(len(set(cl) | {bug_line}), 1),
            }
        )

    n = len(rows)
    m = metrics(rows)
    found, top1, top3, mrr = m["found"], m["top1"], m["top3"], m["mrr"]

    # per-operator breakdown
    per_op: dict[str, list[dict]] = defaultdict(list)
    for r in rows:
        per_op[r["operator"]].append(r)
    op_stats = []
    for op, rs in sorted(per_op.items()):
        k = len(rs)
        f = sum(x["found"] for x in rs)
        t1 = sum(x["top1"] for x in rs)
        t3 = sum(x["top3"] for x in rs)
        mm = sum((1.0 / x["rank"]) for x in rs if x["rank"]) / k
        op_stats.append((op, k, f, t1, t3, mm))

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
    for op, k, f, t1, t3, mm in op_stats:
        lines.append(f"  {op:<26} n={k:<4} found={f:<4} top1={t1:<4} top3={t3:<4} mrr={mm:.3f}")

    lines.append("")
    lines.append(f"per split (dev = Prob001-{DEV_MAX:03d} dipakai menyusun aturan; heldout = sisanya):")
    for sp in ("dev", "heldout"):
        rs = [r for r in rows if r["split"] == sp]
        lines.append(fmt(f"Agent A [{sp}]", metrics(rs)))
        lines.append(fmt(f"tanpa aturan khusus-operator [{sp}]", metrics(rs, "rank_generic")))
        lines.append(fmt(f"baseline acak [{sp}]", random_baseline(rs)))

    lines.append("")
    lines.append("heldout per operator (top-1 | top-3):")
    ho: dict[str, list[dict]] = defaultdict(list)
    for r in rows:
        if r["split"] == "heldout":
            ho[r["operator"]].append(r)
    for op, rs in sorted(ho.items()):
        mm = metrics(rs)
        lines.append(f"  {op:<26} n={mm['n']:<4} top1={mm['top1']:<4} top3={mm['top3']:<4} mrr={mm['mrr']:.3f}")

    lines.append("")
    lines.append("operator-specific rules (disabled in the variant above): " + ", ".join(
        f"{k}->{v}" for k, v in TAILORED_RULES.items()))

    sump = OUT_DIR / "localizer_eval_summary.txt"
    sump.write_text("\n".join(lines) + "\n", encoding="utf-8")
    print("\n".join(lines))


if __name__ == "__main__":
    main()
