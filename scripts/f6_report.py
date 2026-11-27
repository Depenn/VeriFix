"""Laporan F6 (Documentation/F6/Rencana.md, bagian Metrik dan Perbandingan).

Tidak menambah metrik atau perbandingan utama di luar Rencana:
- sel kondisi x tier: lolos, benar (+ Wilson 95%), lolos-palsu, PASS jawaban ke-1,
  menyentuh bug, jawaban, token, detik; K3: anak tangga PASS dan "fragmen peringkat 1
  memuat bug di jawaban pertama";
- UTAMA: K3 vs K1 dan K4 vs K1 per tier, metrik benar: McNemar eksak + selisih dengan
  bootstrap klaster per soal (10.000 ulangan, seed 6000);
- eksploratif: K3 vs K4, dan K0 vs K1 (Tier S);
- kurva dilusi: benar per tier, satu baris per kondisi.

  python scripts/f6_report.py --out results/v3/f6_inti
Hasil: <out>/f6_report.json dan <out>/f6_report.md
"""

from __future__ import annotations

import argparse
import csv
import json
import random
import statistics as st
import sys
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT))

from scripts.f1_report import judge_row, mcnemar_exact, wilson  # noqa: E402

TIER_ORDER = ["S", "X150_heldout", "X400_heldout", "OS", "OX400", "R"]
PRIMARY = [("K3", "K1"), ("K4", "K1")]
EXPLORATORY = [("K3", "K4"), ("K0", "K1")]
B, SEED = 10_000, 6000


def problem_of(pair: str) -> str:
    return pair.split("__")[0]


def boot_diff(pairs, a_ok, b_ok):
    """Selisih (a - b) dalam poin persen, bootstrap klaster per soal."""
    by_prob = {}
    for p in pairs:
        by_prob.setdefault(problem_of(p), []).append(p)
    probs = sorted(by_prob)
    rng = random.Random(SEED)
    diffs = []
    for _ in range(B):
        sample = [p for _ in probs for p in by_prob[rng.choice(probs)]]
        diffs.append(100 * (sum(a_ok[p] for p in sample) - sum(b_ok[p] for p in sample)) / len(sample))
    diffs.sort()
    return round(diffs[int(0.025 * B)], 1), round(diffs[int(0.975 * B) - 1], 1)


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument("--out", default="results/v3/f6_inti")
    ap.add_argument("--workers", type=int, default=6)
    args = ap.parse_args()
    out = ROOT / args.out
    rows = list(csv.DictReader((out / "summary.csv").open(encoding="utf-8", newline="")))
    res = list(ThreadPoolExecutor(args.workers).map(lambda r: judge_row(out, r), rows))
    J = {(r["tier"], r["condition"], r["pair"]): j for r, j in zip(rows, res)}
    R = {(r["tier"], r["condition"], r["pair"]): r for r in rows}

    def rec(r):
        return json.loads((out / f"{r['tier']}_{r['condition']}" / f"run_{r['pair']}.json").read_text(encoding="utf-8"))

    tiers = [t for t in TIER_ORDER if any(r["tier"] == t for r in rows)]
    conds = [c for c in ("K0", "K1", "K3", "K4") if any(r["condition"] == c for r in rows)]
    report = {"cells": [], "primary": [], "exploratory": [], "curve": {}}
    for t in tiers:
        for c in conds:
            rs = [r for r in rows if r["tier"] == t and r["condition"] == c]
            if not rs:
                continue
            n = len(rs)
            lolos = sum(r["passed"] == "True" for r in rs)
            benar = sum(bool(J[(t, c, r["pair"])].get("benar")) for r in rs)
            cell = {
                "tier": t, "condition": c, "n": n, "lolos": lolos, "benar": benar, "benar_ci": wilson(benar, n),
                "lolos_palsu": lolos - benar, "first": sum(r["pass_first_call"] == "True" for r in rs),
                "touched_bug": sum(r["touched_bug"] == "True" for r in rs if r["passed"] == "True"),
                "limit": sum(r["status"] == "LIMIT" for r in rs),
                "calls": sum(int(r["calls"]) for r in rs),
                "prompt_tokens_median": st.median(int(r["prompt_tokens"]) for r in rs),
                "seconds_median": st.median(float(r["seconds"]) for r in rs),
            }
            if c == "K3":
                stages, top1 = {}, 0
                for r in rs:
                    x = rec(r)
                    if x.get("pass_stage") is not None:
                        stages[x["pass_stage"]] = stages.get(x["pass_stage"], 0) + 1
                    s0 = next((s for s in x["steps"] if not s.get("infra_error")), None)
                    bl = set(int(b) for b in r["bug_lines"].split())
                    if s0 and s0.get("ranges") and any(lo <= b <= hi for lo, hi in s0["ranges"] for b in bl):
                        top1 += 1
                cell["pass_stage"] = dict(sorted(stages.items()))
                cell["top1_contains_bug"] = top1
            report["cells"].append(cell)
            report["curve"].setdefault(c, {})[t] = round(100 * benar / n, 1)

    for kind, comps in (("primary", PRIMARY), ("exploratory", EXPLORATORY)):
        for a, b in comps:
            for t in tiers:
                pairs = sorted({r["pair"] for r in rows if r["tier"] == t and (t, a, r["pair"]) in R and (t, b, r["pair"]) in R})
                if not pairs:
                    continue
                ok = {k: {p: bool(J[(t, k, p)].get("benar")) for p in pairs} for k in (a, b)}
                only_a = [p for p in pairs if ok[a][p] and not ok[b][p]]
                only_b = [p for p in pairs if ok[b][p] and not ok[a][p]]
                report[kind].append({
                    "tier": t, "a": a, "b": b, "n": len(pairs), "benar_a": sum(ok[a].values()), "benar_b": sum(ok[b].values()),
                    "diff_points": round(100 * (sum(ok[a].values()) - sum(ok[b].values())) / len(pairs), 1),
                    "diff_ci_cluster": boot_diff(pairs, ok[a], ok[b]),
                    "only_a": only_a, "only_b": only_b, "mcnemar_p": mcnemar_exact(len(only_a), len(only_b)),
                })

    md = ["| Tier | Kondisi | N | Lolos | Benar | Benar 95% | Lolos-palsu | PASS ke-1 | Menyentuh bug | Jawaban | Token masuk (median) | Detik (median) | K3: top-1 memuat bug | K3: anak tangga PASS | LIMIT |",
          "|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|"]
    for x in report["cells"]:
        md.append(f"| {x['tier']} | {x['condition']} | {x['n']} | {x['lolos']} | {x['benar']} | {x['benar_ci'][0]:.2f}–{x['benar_ci'][1]:.2f} | "
                  f"{x['lolos_palsu']} | {x['first']} | {x['touched_bug']} | {x['calls']} | {x['prompt_tokens_median']:.0f} | {x['seconds_median']:.1f} | "
                  f"{x.get('top1_contains_bug', '')} | {x.get('pass_stage', '')} | {x['limit']} |")
    for kind, title in (("primary", "Perbandingan utama (benar)"), ("exploratory", "Eksploratif (benar)")):
        md += ["", f"**{title}**", "", "| Tier | Uji | Benar | Selisih (poin) | Selang bootstrap klaster 95% | Hanya kiri | Hanya kanan | McNemar p |", "|---|---|---|---|---|---|---|---|"]
        for x in report[kind]:
            md.append(f"| {x['tier']} | {x['a']} vs {x['b']} | {x['benar_a']} vs {x['benar_b']} / {x['n']} | {x['diff_points']} | "
                      f"{x['diff_ci_cluster'][0]} s.d. {x['diff_ci_cluster'][1]} | {len(x['only_a'])} | {len(x['only_b'])} | {x['mcnemar_p']} |")
    md += ["", "**Kurva dilusi (% benar)**", "", "| Kondisi | " + " | ".join(tiers) + " |", "|---|" + "---|" * len(tiers)]
    for c, v in report["curve"].items():
        md.append(f"| {c} | " + " | ".join(str(v.get(t, "—")) for t in tiers) + " |")
    (out / "f6_report.json").write_text(json.dumps(report, indent=2), encoding="utf-8")
    (out / "f6_report.md").write_text("\n".join(md) + "\n", encoding="utf-8")
    print("\n".join(md))


if __name__ == "__main__":
    main()
