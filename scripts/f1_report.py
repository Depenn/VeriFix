"""Laporan F1 dari berkas hasil (Documentation/F1/Rencana.md, bagian Metrik).

- PASS (lolos) per kondisi x tier + selang Wilson 95%;
- PASS di jawaban pertama, PASS yang menyentuh baris bug;
- jawaban ditolak format/guard, LIMIT, token, detik;
- McNemar eksak (binomial pada pasangan sumbang) K4 vs K1 per tier;
- hakim akhir F2 untuk tiap kandidat yang lolos: benar = lolos + stimulus baru + bukan BEDA.

  python scripts/f1_report.py --out results/v3/f1 [--no-judge]
Hasil: <out>/report.json dan <out>/report.md
"""

from __future__ import annotations

import argparse
import csv
import json
import math
import re
import statistics as st
import sys
import tempfile
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path
from types import SimpleNamespace

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT))

from src.final_judge import judge, single_module_ports  # noqa: E402
from tools.stitch import RESET_NAMES  # noqa: E402

# Jadwal reset dibaca dari tb.sv umpan balik (gen_diff_tb), supaya stimulus baru hakim akhir
# memakai jadwal reset yang sama. Tier X: nama netral `n###`; Tier R (F5): nama asli
# (`reset`, `rst_n`, ...). Sebelum 26 Nov malam hanya `n\d+`, sehingga di Tier R reset
# diperlakukan sebagai data acak (ditemukan sebelum run F6).
RESET_LINE = re.compile(r"^\s*([A-Za-z_]\w*) <= \(\(\$random\(sd\) & 15\) == 0\) \? 1'b([01])", re.M)


def wilson(k: int, n: int, z: float = 1.96):
    if n == 0:
        return (0.0, 0.0)
    p = k / n
    d = 1 + z * z / n
    c = p + z * z / (2 * n)
    h = z * math.sqrt(p * (1 - p) / n + z * z / (4 * n * n))
    return (round((c - h) / d, 3), round((c + h) / d, 3))


def mcnemar_exact(b: int, c: int) -> float:
    n = b + c
    if n == 0:
        return 1.0
    k = min(b, c)
    p = sum(math.comb(n, i) for i in range(k + 1)) / 2 ** n
    return round(min(1.0, 2 * p), 4)


def x_ports(pdir: Path):
    """Port Tier X + reset dari tb.sv (nama reset asli sudah dinetralkan)."""
    ns = single_module_ports((pdir / "ref.sv").read_text(encoding="utf-8"))
    resets = {m.group(1): int(m.group(2)) for m in RESET_LINE.finditer((pdir / "tb.sv").read_text(encoding="utf-8"))}
    return SimpleNamespace(top_inputs=ns.top_inputs, top_outputs=ns.top_outputs, has_clk=ns.has_clk, resets=resets)


def judge_row(out: Path, row: dict) -> dict:
    tier, cond, pair = row["tier"], row["condition"], row["pair"]
    best = out / "work" / f"{tier}_{cond}" / pair / f"{cond}_best.sv"
    if row["passed"] != "True" or not best.exists():
        return {}
    cand = best.read_text(encoding="utf-8")
    if tier in ("S", "OS"):
        injected = ROOT / "data" / ("injected_o" if tier == "OS" else "injected")
        prob = json.loads((injected / f"{pair}.json").read_text(encoding="utf-8"))["problem"]
        ref = (ROOT / "Dataset" / "patched" / f"{prob}_ref.sv").read_text(encoding="utf-8")
        ports = None
    else:
        pdir = ROOT / "data" / ("tier_r" if tier == "R" else "stitched") / ("" if tier == "R" else tier) / pair
        ref = (pdir / "ref.sv").read_text(encoding="utf-8")
        ports = x_ports(pdir)
    with tempfile.TemporaryDirectory() as d:
        return judge(ref, cand, lolos=True, work=Path(d), ports=ports)


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument("--out", default="results/v3/f1")
    ap.add_argument("--no-judge", action="store_true")
    ap.add_argument("--workers", type=int, default=6)
    args = ap.parse_args()
    out = ROOT / args.out
    rows = list(csv.DictReader((out / "summary.csv").open(encoding="utf-8", newline="")))

    judged = {}
    if not args.no_judge:
        res = list(ThreadPoolExecutor(args.workers).map(lambda r: judge_row(out, r), rows))
        judged = {(r["tier"], r["condition"], r["pair"]): j for r, j in zip(rows, res)}

    def runrec(r):
        return json.loads((out / f"{r['tier']}_{r['condition']}" / f"run_{r['pair']}.json").read_text(encoding="utf-8"))

    cells = {}
    for r in rows:
        cells.setdefault((r["tier"], r["condition"]), []).append(r)
    table = []
    for (tier, cond), rs in sorted(cells.items(), key=lambda x: (x[0][0] != "S", x[0])):
        n = len(rs)
        lolos = sum(r["passed"] == "True" for r in rs)
        benar = sum(bool(judged.get((tier, cond, r["pair"]), {}).get("benar")) for r in rs) if judged else None
        recs = [runrec(r) for r in rs]
        rejected = sum(1 for rec in recs for s in rec["steps"] if s.get("edit_error"))
        replies = sum(rec["calls"] for rec in recs)
        table.append({
            "tier": tier, "condition": cond, "n": n,
            "lolos": lolos, "lolos_ci": wilson(lolos, n),
            "benar": benar, "benar_ci": wilson(benar, n) if benar is not None else None,
            "pass_first_call": sum(r["pass_first_call"] == "True" for r in rs),
            "pass_touched_bug": sum(r["passed"] == "True" and r["touched_bug"] == "True" for r in rs),
            "limit": sum(r["status"] == "LIMIT" for r in rs),
            "formal": {v: sum(1 for r in rs if judged.get((tier, cond, r["pair"]), {}).get("formal") == v) for v in ("SETARA", "BEDA", "TAK-TAHU")} if judged else None,
            "fresh_fail": sum(1 for r in rs if judged.get((tier, cond, r["pair"])) and not judged[(tier, cond, r["pair"])]["fresh_ok"]) if judged else None,
            "replies": replies, "rejected_replies": rejected,
            "median_prompt_tokens_per_reply": st.median(int(r["prompt_tokens"]) / max(1, int(r["calls"])) for r in rs),
            "median_seconds": st.median(float(r["seconds"]) for r in rs),
        })

    tests = {}
    for tier in sorted({r["tier"] for r in rows}):
        for metric in ("lolos", "benar"):
            def ok(cond, pair):
                if metric == "lolos":
                    return any(r["passed"] == "True" for r in rows if r["tier"] == tier and r["condition"] == cond and r["pair"] == pair)
                return bool(judged.get((tier, cond, pair), {}).get("benar"))
            if metric == "benar" and not judged:
                continue
            pairs = sorted({r["pair"] for r in rows if r["tier"] == tier})
            b = sum(ok("K4", p) and not ok("K1", p) for p in pairs)
            c = sum(ok("K1", p) and not ok("K4", p) for p in pairs)
            k4, k1 = sum(ok("K4", p) for p in pairs), sum(ok("K1", p) for p in pairs)
            tests[f"{tier}_{metric}"] = {"K4": k4, "K1": k1, "diff_points": round(100 * (k4 - k1) / max(1, len(pairs)), 1),
                                         "K4_only": b, "K1_only": c, "mcnemar_p": mcnemar_exact(b, c)}

    report = {"table": table, "k4_vs_k1": tests, "judged": {f"{k[0]}_{k[1]}_{k[2]}": v for k, v in judged.items() if v}}
    (out / "report.json").write_text(json.dumps(report, indent=2), encoding="utf-8")

    md = ["| Tier | Kondisi | N | Lolos | Selang 95% | Benar | PASS jawaban ke-1 | PASS menyentuh bug | LIMIT | Jawaban ditolak / total | Token masuk/jawaban (median) | Detik (median) |",
          "|---|---|---|---|---|---|---|---|---|---|---|---|"]
    for t in table:
        md.append(f"| {t['tier']} | {t['condition']} | {t['n']} | {t['lolos']} | {t['lolos_ci'][0]:.2f}–{t['lolos_ci'][1]:.2f} | "
                  f"{t['benar'] if t['benar'] is not None else '-'} | {t['pass_first_call']} | {t['pass_touched_bug']} | {t['limit']} | "
                  f"{t['rejected_replies']}/{t['replies']} | {t['median_prompt_tokens_per_reply']:.0f} | {t['median_seconds']:.1f} |")
    md.append("")
    md.append("| Uji | K4 | K1 | Selisih (poin) | Hanya K4 | Hanya K1 | McNemar p |")
    md.append("|---|---|---|---|---|---|---|")
    for k, v in tests.items():
        md.append(f"| {k} | {v['K4']} | {v['K1']} | {v['diff_points']} | {v['K4_only']} | {v['K1_only']} | {v['mcnemar_p']} |")
    (out / "report.md").write_text("\n".join(md) + "\n", encoding="utf-8")
    print("\n".join(md))


if __name__ == "__main__":
    main()
