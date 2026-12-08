"""Agent A v3 evaluation (Blueprint v3 §7 F3).

Subcommands:
  cache       simulate the broken code once, store the Hint/Mismatches lines of the log in
              eval/a3_cache/<tier>/<pair>.log (legitimate Agent A input; not the answer key)
  soundness   the bug fragment must be inside the INTERSECTION of the cones of all failing outputs
  eval        per-tier metrics for v3 (+ablation), v1, random, "direct writer"
  tune        weight grid, DEV split ONLY (S dev + X400_tune)

Heldout (`--split heldout`) requires the historical `eval/agent_a_v3_freeze.json`
record and its commit in git history. The code freeze was lifted on 2026-12-07; this
check preserves the original heldout protocol (Blueprint v3 §8 rule 1).

  python eval/agent_a_v3_eval.py cache --tier S
  python eval/agent_a_v3_eval.py cache --tier X400_tune
  python eval/agent_a_v3_eval.py soundness --tier S
  python eval/agent_a_v3_eval.py tune
  python eval/agent_a_v3_eval.py eval --tier X400 --split dev
"""

from __future__ import annotations

import argparse
import itertools
import json
import re
import statistics as st
import subprocess
import sys
import tempfile
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT))

from src.agent_a_localizer import Localizer  # noqa: E402
from src.agent_a_v3 import expected_rank, fragments, localize_v3, outputs_from_log, p_topk  # noqa: E402
from src.agent_c_validator import Validator  # noqa: E402

CACHE = ROOT / "eval" / "a3_cache"
FREEZE = ROOT / "eval" / "agent_a_v3_freeze.json"
DEV_MAX = 127
KEEP = re.compile(r"^(Hint: Output .*|Mismatches: .*)$", re.M)


def split_of(problem: str) -> str:
    return "dev" if int(problem[4:7]) <= DEV_MAX else "heldout"


def cases(tier: str):
    """[(pair, problem, buggy_code, tb, ref, bug_lines)]."""
    out = []
    if tier == "S":
        for p in sorted((ROOT / "data" / "injected").glob("*.json")):
            d = json.loads(p.read_text(encoding="utf-8"))
            pr = d["problem"]
            out.append((p.stem, pr, d["buggy"], ROOT / "Dataset" / "patched" / f"{pr}_test.sv",
                        ROOT / "Dataset" / "patched" / f"{pr}_ref.sv", [d["bug_line"]]))
    else:
        for pdir in sorted((ROOT / "data" / "stitched" / tier).glob("*")):
            if not (pdir / "meta.json").exists():
                continue
            meta = json.loads((pdir / "meta.json").read_text(encoding="utf-8"))
            out.append((pdir.name, meta["problem"], (pdir / "buggy.sv").read_text(encoding="utf-8"),
                        pdir / "tb.sv", pdir / "ref.sv", meta["bug_lines"]))
    return out


def log_of(tier: str, pair: str) -> str:
    return (CACHE / tier / f"{pair}.log").read_text(encoding="utf-8")


def cmd_cache(tier: str, workers: int):
    (CACHE / tier).mkdir(parents=True, exist_ok=True)

    def one(c):
        pair, _pr, code, tb, ref, _ = c
        dst = CACHE / tier / f"{pair}.log"
        if dst.exists():
            return
        with tempfile.TemporaryDirectory() as d:
            (Path(d) / "c.sv").write_text(code, encoding="utf-8", newline="\n")
            r = Validator(workdir=Path(d) / "v").validate(str(Path(d) / "c.sv"), str(tb), ref_v_path=str(ref))
            log = Path(r.sim_log).read_text(encoding="utf-8", errors="ignore") if r.sim_log else ""
        dst.write_text("\n".join(KEEP.findall(log)) + "\n", encoding="utf-8", newline="\n")

    list(ThreadPoolExecutor(workers).map(one, cases(tier)))
    print(f"cache {tier}: {len(list((CACHE / tier).glob('*.log')))} log")


def bug_fragment(frs, bug_lines):
    return next(f.index for f in frs if f.first <= bug_lines[0] <= f.last)


def cmd_soundness(tier: str):
    bad, n = [], 0
    for pair, pr, code, _tb, _ref, bug in cases(tier):
        log = log_of(tier, pair)
        ranked = localize_v3(code, log)
        _m, frs = fragments(code)
        bi = bug_fragment(frs, bug)
        tgt = next(f for f in ranked if f.index == bi)
        n += 1
        if not tgt.candidate:
            m, _ = fragments(code)
            outs = [p.name for p in m.ports if p.direction == "output"]
            fail, _p = outputs_from_log(log, outs)
            bad.append((pair, fail, sorted(tgt.writes)[:5]))
    print(f"{tier}: bug fragment in candidate set {n - len(bad)}/{n}")
    for b in bad[:40]:
        print("  MISS", b)
    return bad


# ---------------------------------------------------------------------------
# Metrics
# ---------------------------------------------------------------------------


def v1_fragment_rank(code, frs, bi):
    """Agent A v1 (regex, frozen): fragment rank = rank of its best line."""
    sus = Localizer().localize_text(code)
    order = []
    for s in sus:
        f = next((f.index for f in frs if f.first <= s.line <= f.last), None)
        if f is not None and f not in order:
            order.append(f)
    if bi in order:
        return order.index(bi) + 1.0, order.index(bi), 1
    rest = len(frs) - len(order)
    return len(order) + (rest + 1) / 2, len(order), rest


def direct_rank(frs, log, bi, outs):
    """Baseline: fragments that directly write a failing output first (tied), then the rest."""
    fail, _ = outputs_from_log(log, outs)
    direct = {f.index for f in frs if f.writes & set(fail)}
    if bi in direct:
        return (len(direct) + 1) / 2, 0, len(direct)
    rest = len(frs) - len(direct)
    return len(direct) + (rest + 1) / 2, len(direct), rest


def evaluate(tier, split, weights, variants=True):
    rows = []
    for pair, pr, code, _tb, _ref, bug in cases(tier):
        if split != "all" and split_of(pr) != split:
            continue
        log = log_of(tier, pair)
        m, frs = fragments(code)
        outs = [p.name for p in m.ports if p.direction == "output"]
        bi = bug_fragment(frs, bug)
        n = len(frs)
        total_lines = sum(f.lines for f in frs)
        res = {"pair": pair, "n_frag": n, "operator": pair.split("__")[1]}
        methods = {"v3": weights}
        if variants:
            methods.update({
                "v3_no_lint": {**weights, "lint": 0.0},
                "v3_no_ochiai": {**weights, "ochiai": 0.0},
                "v3_no_distance": {**weights, "distance": 0.0},
                "cone_only": {"ochiai": 0.0, "distance": 0.0, "lint": 0.0},
            })
        for name, w in methods.items():
            ranked = localize_v3(code, log, w)
            er, above, ties = expected_rank(ranked, bi)
            cand = [f for f in ranked if f.candidate]
            # Line level: lines in a higher-ranked fragment come first; lines in the
            # tied fragment group (including the bug fragment itself) are treated as tied.
            tgt = next(f for f in ranked if f.index == bi)
            key = lambda f: (f.candidate, round(f.score, 9))  # noqa: E731
            l_above = sum(f.lines for f in ranked if key(f) != key(tgt) and
                          ((f.candidate and not tgt.candidate) or (f.candidate == tgt.candidate and f.score > tgt.score)))
            l_ties = sum(f.lines for f in ranked if key(f) == key(tgt))
            res[name] = {"rank": er, "top1": p_topk(above, ties, 1), "top3": p_topk(above, ties, 3),
                         "top5": p_topk(above, ties, 5), "rr": _exp_rr(above, ties),
                         "line_top1": p_topk(l_above, l_ties, 1), "line_top3": p_topk(l_above, l_ties, 3),
                         "cand_frac_lines": sum(f.lines for f in cand) / total_lines,
                         "in_cand": tgt.candidate}
            if name == "v3":
                top3 = ranked[:3]
                res["ladder"] = {
                    "top1_hit": res[name]["top1"], "top1_lines": ranked[0].lines,
                    "top3_hit": res[name]["top3"], "top3_lines": sum(f.lines for f in top3),
                    "cone_hit": 1.0 if res[name]["in_cand"] else 0.0, "cone_lines": sum(f.lines for f in cand),
                    "module_lines": total_lines,
                }
        for name, (er, above, ties) in {"v1": v1_fragment_rank(code, frs, bi), "direct": direct_rank(frs, log, bi, outs),
                                         "random": (None, 0, n)}.items():
            res[name] = {"rank": er if er is not None else (n + 1) / 2, "top1": p_topk(above, ties, 1),
                         "top3": p_topk(above, ties, 3), "top5": p_topk(above, ties, 5), "rr": _exp_rr(above, ties)}
        rows.append(res)
    return rows


def _exp_rr(above, ties):
    return sum(1.0 / (above + k) for k in range(1, ties + 1)) / ties


def summarize(rows, methods=None):
    methods = methods or [k for k in rows[0] if isinstance(rows[0][k], dict) and "rr" in rows[0][k]]
    out = {"n": len(rows), "median_fragments": st.median(r["n_frag"] for r in rows)}
    for mth in methods:
        keys = ("top1", "top3", "top5", "rr") + (("line_top1", "line_top3") if "line_top1" in rows[0][mth] else ())
        out[mth] = {k: round(sum(r[mth][k] for r in rows) / len(rows), 3) for k in keys}
        if "cand_frac_lines" in rows[0][mth]:
            out[mth]["cand_frac_lines"] = round(st.median(r[mth]["cand_frac_lines"] for r in rows), 3)
            out[mth]["in_cand"] = round(sum(r[mth]["in_cand"] for r in rows) / len(rows), 3)
    if "ladder" in rows[0]:
        L = [r["ladder"] for r in rows]
        out["ladder"] = {k: round(st.median(x[k] for x in L), 3) if k.endswith("lines") else round(sum(x[k] for x in L) / len(L), 3)
                         for k in L[0]}
    return out


def require_freeze_record():
    if not FREEZE.exists():
        raise SystemExit("heldout refused: historical freeze record is missing (the original heldout protocol required it)")
    commit = json.loads(FREEZE.read_text(encoding="utf-8"))["commit"]
    if subprocess.run(["git", "cat-file", "-e", commit + "^{commit}"], cwd=ROOT).returncode != 0:
        raise SystemExit(f"heldout refused: historical freeze commit {commit} is not in git")
    return commit


GRID = [0.0, 0.5, 1.0, 2.0]


def cmd_tune(out_path: str = ""):
    """Weight grid on X400_tune (dev, not the 47 F1 pairs). Objective: fragment MRR, then Top-1.

    Each stratum's score is computed once per pair; each weight combination only
    recomputes the ranking. All combinations are stored.
    """
    pre = []
    for pair, pr, code, _tb, _ref, bug in cases("X400_tune"):
        if split_of(pr) != "dev":
            continue
        ranked = localize_v3(code, log_of("X400_tune", pair))
        _m, frs = fragments(code)
        bi = bug_fragment(frs, bug)
        pre.append([(f.index == bi, f.candidate, f.parts) for f in ranked])
    results = []
    for w1, w2, w4 in itertools.product(GRID, GRID, GRID):
        w = {"ochiai": w1, "distance": w2, "lint": w4}
        rr = t1 = t3 = 0.0
        for frs in pre:
            sc = [(is_bug, cand, round(sum(w[k] * v for k, v in parts.items()), 9)) for is_bug, cand, parts in frs]
            tb = next(x for x in sc if x[0])
            above = sum(1 for x in sc if (x[1] and not tb[1]) or (x[1] == tb[1] and x[2] > tb[2]))
            ties = sum(1 for x in sc if x[1] == tb[1] and x[2] == tb[2])
            rr += _exp_rr(above, ties)
            t1 += p_topk(above, ties, 1)
            t3 += p_topk(above, ties, 3)
        n = len(pre)
        results.append({"weights": w, "rr": round(rr / n, 4), "top1": round(t1 / n, 4), "top3": round(t3 / n, 4)})
    results.sort(key=lambda r: (-r["rr"], -r["top1"]))
    for r in results[:8]:
        print(r)
    if out_path:
        Path(out_path).write_text(json.dumps({"n": len(pre), "grid": GRID, "results": results}, indent=2), encoding="utf-8")
    return results[0]


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("cmd", choices=["cache", "soundness", "eval", "tune"])
    ap.add_argument("--tier", default="S")
    ap.add_argument("--split", default="dev", choices=["dev", "heldout", "all"])
    ap.add_argument("--weights", default="")
    ap.add_argument("--workers", type=int, default=8)
    ap.add_argument("--out", default="")
    args = ap.parse_args()
    if args.cmd == "cache":
        cmd_cache(args.tier, args.workers)
    elif args.cmd == "soundness":
        cmd_soundness(args.tier)
    elif args.cmd == "tune":
        cmd_tune(args.out)
    else:
        if args.split != "dev":
            require_freeze_record()
        w = json.loads(args.weights) if args.weights else json.loads(FREEZE.read_text(encoding="utf-8"))["weights"] if FREEZE.exists() else {}
        rows = evaluate(args.tier, args.split, w)
        s = summarize(rows)
        multi = [r for r in rows if r["n_frag"] >= 2]
        if multi and len(multi) < len(rows):
            s["subset_2plus_fragments"] = summarize(multi)
        print(json.dumps(s, indent=2))
        if args.out:
            Path(args.out).write_text(json.dumps({"summary": s, "rows": rows}, indent=2), encoding="utf-8")


if __name__ == "__main__":
    main()
