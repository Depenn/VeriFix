"""F7 tables (English) for the semester-1 report. Every number is read from result files.

  python scripts/f7_tables.py
Output: Documentation/F7/tables/*.md and Documentation/F7/tables/stats.json

Sources:
- results/v3/f6_{inti,o,r}/f6_report.json      (F6 cells, comparisons)
- eval/agent_a_v3_heldout_{X400,S}.json          (F3 held-out localization)
- data/injected/*.json, data/stitched/<tier>/*/buggy.sv  (module lengths of the F6 core pairs)
"""

from __future__ import annotations

import json
import statistics as st
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
OUT = ROOT / "Documentation" / "F7" / "tables"
TIER = {"S": "S", "X150_heldout": "X150", "X400_heldout": "X400", "OS": "OS", "OX400": "OX400", "R": "R"}
COND = {"K0": "K0 regenerate", "K1": "K1 no location", "K3": "K3 Agent A + ladder", "K4": "K4 oracle location"}


def load(rel):
    return json.loads((ROOT / rel).read_text(encoding="utf-8"))


def pct(k, n):
    return f"{100 * k / n:.1f}"


def write(name, lines):
    OUT.mkdir(parents=True, exist_ok=True)
    (OUT / f"{name}.md").write_text("\n".join(lines) + "\n", encoding="utf-8")
    print("wrote", OUT / f"{name}.md")


def cells_table(rep, k3_extra=True):
    head = "| Tier | Condition | N | Pass TB | **Correct** | Correct % (Wilson 95%) | False pass | Pass at reply 1 | Replies | Input tokens / run (median) | Seconds / run (median) |"
    rows = [head, "|---|---|---|---|---|---|---|---|---|---|---|"]
    for c in rep["cells"]:
        lo, hi = c["benar_ci"]
        rows.append(f"| {TIER[c['tier']]} | {COND[c['condition']]} | {c['n']} | {c['lolos']} | **{c['benar']}** | {pct(c['benar'], c['n'])} ({100*lo:.1f}–{100*hi:.1f}) | "
                    f"{c['lolos_palsu']} | {c['first']} | {c['calls']} | {c['prompt_tokens_median']:.0f} | {c['seconds_median']:.1f} |")
    return rows


def comp_table(items):
    rows = ["| Tier | Comparison | Correct (a vs b) / N | Difference (points) | Cluster-bootstrap 95% | Only a : only b | Exact McNemar p |",
            "|---|---|---|---|---|---|---|"]
    for x in items:
        lo, hi = x["diff_ci_cluster"]
        rows.append(f"| {TIER[x['tier']]} | {x['a']} vs {x['b']} | {x['benar_a']} vs {x['benar_b']} / {x['n']} | {x['diff_points']:+.1f} | "
                    f"{lo:+.1f} to {hi:+.1f} | {len(x['only_a'])} : {len(x['only_b'])} | {x['mcnemar_p']} |")
    return rows


def module_lengths():
    pairs = [l.split("#")[0].strip() for l in (ROOT / "eval/f6_inti_pairs.txt").read_text(encoding="utf-8").splitlines()]
    pairs = [p for p in pairs if p]
    out = {"S": [len(load(f"data/injected/{p}.json")["buggy"].splitlines()) for p in pairs]}
    for t in ("X150_heldout", "X400_heldout"):
        out[TIER[t]] = [len((ROOT / "data/stitched" / t / p / "buggy.sv").read_text(encoding="utf-8").splitlines()) for p in pairs]
    return {k: {"median": st.median(v), "min": min(v), "max": max(v), "n": len(v)} for k, v in out.items()}


def main():
    core, o, r = (load(f"results/v3/{p}/f6_report.json") for p in ("f6_inti", "f6_o", "f6_r"))
    fx, fs = load("eval/agent_a_v3_heldout_X400.json")["summary"], load("eval/agent_a_v3_heldout_S.json")["summary"]
    lens = module_lengths()

    write("t1_module_lengths", ["| Tier | Pairs | Module length, raw lines: median (min–max) |", "|---|---|---|"]
          + [f"| {k} | {v['n']} | {v['median']:.0f} ({v['min']}–{v['max']}) |" for k, v in lens.items()])
    write("t2_core_cells", cells_table(core))
    write("t3_core_primary", comp_table(core["primary"]))
    write("t4_core_exploratory", comp_table(core["exploratory"]))
    write("t5_tier_o_r_cells", cells_table(o) + cells_table(r)[2:])
    write("t6_tier_o_r_comparisons", comp_table(o["primary"] + r["primary"]))
    names = [("v3", "Agent A v3"), ("direct", "Direct driver of failing output"), ("v1", "Agent A v1 (regex)"), ("random", "Random fragment")]
    loc = ["| Method | X400 held-out Top-1 | X400 Top-3 | X400 MRR | S held-out Top-1 | S Top-3 | S MRR |", "|---|---|---|---|---|---|---|"]
    for k, n in names:
        a, b = fx[k], fs[k]
        loc.append(f"| {n} | {100*a['top1']:.1f}% | {100*a['top3']:.1f}% | {a['rr']:.3f} | {100*b['top1']:.1f}% | {100*b['top3']:.1f}% | {b['rr']:.3f} |")
    loc.append(f"\nX400 held-out n = {fx['n']}, S held-out n = {fs['n']}. Fragment-level metrics. "
               f"X400 ladder (median lines): top-1 fragment {fx['ladder']['top1_lines']:.0f}, top-3 {fx['ladder']['top3_lines']:.0f}, "
               f"whole cone {fx['ladder']['cone_lines']:.0f}, all fragments {fx['ladder']['module_lines']:.0f} (statement lines inside code fragments).")
    write("t7_localization_f3", loc)
    inloop = ["| Package | Runs (pairs × tiers) | Rank-1 region contains the bug at reply 1 |", "|---|---|---|"]
    for name, rep in (("Core (12 original operators)", core), ("Tier O (6 new operators)", o), ("Tier R (CirFix, human-planted)", r)):
        k3 = [c for c in rep["cells"] if c["condition"] == "K3"]
        h, n = sum(c["top1_contains_bug"] for c in k3), sum(c["n"] for c in k3)
        inloop.append(f"| {name} | {n} ({n // len(k3)} × {len(k3)}) | {h}/{n} ({pct(h, n)}%) |")
    write("t8_localization_in_loop", inloop)
    write("t9_judge_robustness", robustness())
    (OUT / "stats.json").write_text(json.dumps({"module_lengths": lens}, indent=2), encoding="utf-8")


def robustness():
    """Official F6 judge vs. re-judge without the Yosys wall-clock limit (scripts/f6_robust_judge.py, DGX, 16 GB cap)."""
    import csv
    rows = ["| Tier | Condition | Pass TB | Correct, official | Correct, re-judge | Proven equivalent | Different | Unknown: 24-step bound | Unknown: Yosys aborted |",
            "|---|---|---|---|---|---|---|---|---|"]
    for pkg in ("f6_inti", "f6_o", "f6_r"):
        rep = load(f"results/v3/{pkg}/f6_report.json")
        rj = load(f"results/v3/{pkg}/judge_robust.json")
        summ = list(csv.DictReader((ROOT / f"results/v3/{pkg}/summary.csv").open(encoding="utf-8")))
        for c in rep["cells"]:
            js = [rj[f"{c['tier']}|{c['condition']}|{r['pair']}"] for r in summ
                  if r["tier"] == c["tier"] and r["condition"] == c["condition"] and r["passed"] == "True"]
            det = [j.get("formal_detail") or "" for j in js if j["formal"] == "TAK-TAHU"]
            rows.append(f"| {TIER[c['tier']]} | {c['condition']} | {c['lolos']} | {c['benar']} | {sum(bool(j['benar']) for j in js)} | "
                        f"{sum(j['formal'] == 'SETARA' for j in js)} | {sum(j['formal'] == 'BEDA' for j in js)} | "
                        f"{sum(d.startswith('no counterexample') for d in det)} | {sum(not d.startswith('no counterexample') for d in det)} |")
    rows.append("\nRe-judge: same judge, Yosys wall-clock limit removed, 24-step bound kept, 16 GB memory cap per process. "
                "\"Yosys aborted\" = no verdict printed (out of memory in the sampled case).")
    return rows


if __name__ == "__main__":
    main()
