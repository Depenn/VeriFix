"""Laporan uji tangga F4 (Documentation/F4/Rencana.md, bagian "Yang dilaporkan").

Per lapis (meleset/kena dari eval/f4_pairs.txt) dan total, untuk K3, K3v2, K1:
lolos, benar (hakim akhir F2), PASS jawaban ke-1, anak tangga PASS, jawaban dipakai,
pemicu aturan (a) dan (b); McNemar eksak K3v2 vs K3 dan K3v2 vs K1 (lolos dan benar);
lalu aturan keputusan v1/v2 diterapkan apa adanya.

  python scripts/f4_report.py --out results/v3/f4_ladder
Hasil: <out>/f4_report.json dan <out>/f4_report.md
"""

from __future__ import annotations

import argparse
import csv
import json
import sys
from collections import Counter
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT))

from scripts.f1_report import judge_row, mcnemar_exact  # noqa: E402

CONDS = ("K3", "K3v2", "K1")


def strata(pairs_file: Path) -> dict:
    out = {}
    for line in pairs_file.read_text(encoding="utf-8").splitlines():
        if line.startswith("#") or not line.strip():
            continue
        pair, _, note = line.partition("#")
        out[pair.strip()] = note.split()[0]
    return out


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument("--out", default="results/v3/f4_ladder")
    ap.add_argument("--pairs-file", default="eval/f4_pairs.txt")
    ap.add_argument("--workers", type=int, default=6)
    args = ap.parse_args()
    out = ROOT / args.out
    lap = strata(ROOT / args.pairs_file)
    rows = [r for r in csv.DictReader((out / "summary.csv").open(encoding="utf-8", newline="")) if r["condition"] in CONDS]
    res = list(ThreadPoolExecutor(args.workers).map(lambda r: judge_row(out, r), rows))
    by = {}
    for r, j in zip(rows, res):
        rec = json.loads((out / f"{r['tier']}_{r['condition']}" / f"run_{r['pair']}.json").read_text(encoding="utf-8"))
        by[(r["condition"], r["pair"])] = {
            "lolos": r["passed"] == "True", "benar": bool(j.get("benar")), "first": r["pass_first_call"] == "True",
            "stage": rec.get("pass_stage"), "calls": rec["calls"], "status": rec["status"],
            "expanded": sum(1 for s in rec["steps"] if s.get("expanded")),
            "repeat": sum(1 for s in rec["steps"] if s.get("repeat")),
            "fresh_ok": j.get("fresh_ok"), "formal": j.get("formal"),
        }
    pairs = sorted({p for _c, p in by})
    groups = {"meleset": [p for p in pairs if lap.get(p) == "meleset"], "kena": [p for p in pairs if lap.get(p) == "kena"], "total": pairs}

    report = {"n_pairs": len(pairs), "groups": {}, "tests": {}, "per_pair": {f"{c}|{p}": v for (c, p), v in by.items()}}
    for g, ps in groups.items():
        cell = {}
        for c in CONDS:
            vs = [by[(c, p)] for p in ps if (c, p) in by]
            cell[c] = {
                "n": len(vs), "lolos": sum(v["lolos"] for v in vs), "benar": sum(v["benar"] for v in vs),
                "first": sum(v["first"] for v in vs), "calls": sum(v["calls"] for v in vs),
                "stage": dict(sorted(Counter(v["stage"] for v in vs if v["lolos"]).items(), key=lambda x: str(x[0]))),
                "rule_a": sum(v["expanded"] for v in vs), "rule_b": sum(v["repeat"] for v in vs),
                "limit": sum(v["status"] == "LIMIT" for v in vs),
            }
        report["groups"][g] = cell
        for a, b in (("K3v2", "K3"), ("K3v2", "K1"), ("K3", "K1")):
            for m in ("lolos", "benar"):
                ps2 = [p for p in ps if (a, p) in by and (b, p) in by]
                only_a = [p for p in ps2 if by[(a, p)][m] and not by[(b, p)][m]]
                only_b = [p for p in ps2 if by[(b, p)][m] and not by[(a, p)][m]]
                report["tests"][f"{g}|{a}_vs_{b}|{m}"] = {"only_" + a: only_a, "only_" + b: only_b,
                                                          "mcnemar_p": mcnemar_exact(len(only_a), len(only_b))}

    # Aturan keputusan (Rencana.md), dihitung di total, metrik benar.
    t = report["tests"]["total|K3v2_vs_K3|benar"]
    v2, v1 = len(t["only_K3v2"]), len(t["only_K3"])
    mel = report["groups"]["meleset"]
    if v2 >= 1 and v2 > v1:
        decision = "v2 (benar-sendiri v2 lebih banyak)"
    elif v2 == v1:
        decision = "v2 (seri, jawaban lapis meleset lebih sedikit)" if mel["K3v2"]["calls"] < mel["K3"]["calls"] else "v1 (seri, jawaban tidak lebih hemat)"
    else:
        decision = "v1 (v1 lebih banyak benar-sendiri; v2 hasil negatif)"
    report["decision"] = decision

    md = ["| Lapis | Kondisi | N | Lolos | Benar | PASS jawaban ke-1 | Jawaban dipakai | Anak tangga PASS | Aturan (a) | Aturan (b) | LIMIT |",
          "|---|---|---|---|---|---|---|---|---|---|---|"]
    for g, cell in report["groups"].items():
        for c in CONDS:
            x = cell[c]
            md.append(f"| {g} | {c} | {x['n']} | {x['lolos']} | {x['benar']} | {x['first']} | {x['calls']} | "
                      f"{', '.join(f'{k}: {v}' for k, v in x['stage'].items())} | {x['rule_a']} | {x['rule_b']} | {x['limit']} |")
    md += ["", "| Lapis | Uji | Metrik | Hanya kiri | Hanya kanan | McNemar p |", "|---|---|---|---|---|---|"]
    for k, v in report["tests"].items():
        g, test, m = k.split("|")
        a, b = test.split("_vs_")
        md.append(f"| {g} | {a} vs {b} | {m} | {len(v['only_' + a])} {v['only_' + a]} | {len(v['only_' + b])} {v['only_' + b]} | {v['mcnemar_p']} |")
    md += ["", f"**Keputusan menurut aturan:** {decision}"]
    (out / "f4_report.json").write_text(json.dumps(report, indent=2), encoding="utf-8")
    (out / "f4_report.md").write_text("\n".join(md) + "\n", encoding="utf-8")
    print("\n".join(md))


if __name__ == "__main__":
    main()
