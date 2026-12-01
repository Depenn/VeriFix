"""Phase 8 report: run validity checks + primary metrics.

Rules and metrics: the removed v1 phase-8 plan (see Documentation/ARCHIVE.md). Only reads run records and
the answer key for analysis; does not call the AI.

  python eval/phase8_report.py --out results/phase8 --manifest eval/phase8_pairs.txt --replay results/phase8_replay

Writes <out>/phase8_report.txt and <out>/phase8_detail.csv. The CSV file is used for
paired comparison in phase 9. Exit code 1 if any validity check fails.
"""

from __future__ import annotations

import argparse
import csv
import json
import random
import statistics
import sys
from collections import Counter, defaultdict
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT))

from eval import gate2_report as g2  # noqa: E402
from eval.statements import statement_pointed  # noqa: E402

BOOTSTRAP_REPS = 10000
BOOTSTRAP_SEED = 42
GUARD_TOLERANCE = 1  # same as the default guard_check in src/agent_b_fixer.py

DETAIL_FIELDS = [
    "pair", "problem", "operator", "bug_line", "bug_rank_A", "in_guard_reach", "statement_pointed", "status", "reason",
    "pass_round", "pass_round1", "touches_bug_line", "pass_round1_touching", "exact", "lines_changed",
    "api_calls", "iterations", "rollbacks", "elapsed", "escalated", "timeouts_round1", "timeouts_round2",
]


def cluster_bootstrap(flags_by_problem: dict, reps: int = BOOTSTRAP_REPS, seed: int = BOOTSTRAP_SEED) -> tuple:
    """95% interval by resampling PROBLEMS, not pairs.

    Two pairs from the same problem are not independent, so the Wilson interval is too narrow.
    """
    problems = sorted(flags_by_problem)
    if not problems:
        return (0.0, 0.0)
    rng = random.Random(seed)
    rates = []
    for _ in range(reps):
        k = n = 0
        for _p in problems:
            flags = flags_by_problem[rng.choice(problems)]
            k += sum(flags)
            n += len(flags)
        rates.append(k / n)
    rates.sort()
    return (rates[int(0.025 * reps)], rates[min(reps - 1, int(0.975 * reps))])


def timeouts_by_round(rec: dict) -> dict:
    out = {1: 0, 2: 0}
    for it in rec.get("iterations", []):
        if not it.get("baseline") and "timed out" in (it.get("error") or ""):
            out[it.get("round", 1)] += 1
    return out


def first_suspects(rec: dict) -> list:
    first = next((it for it in rec.get("iterations", []) if it.get("iter") == 1), None)
    return (first or {}).get("suspects") or []


def in_guard_reach(rec: dict, bug_line: int) -> bool:
    """The bug line can be changed in round 1: a suspect line is within the guard tolerance."""
    return any(abs(bug_line - s) <= GUARD_TOLERANCE for s in first_suspects(rec))


def detail_rows(names: list, rows: dict, recs: dict, pairs: dict, quality: dict) -> list:
    out = []
    for name in names:
        rec, row, pair = recs.get(name, {}), rows.get(name, {}), pairs[name]
        q = quality.get(name, {})
        t = timeouts_by_round(rec)
        passed = rec.get("status") == "PASS"
        round1 = passed and rec.get("pass_round") == 1
        touches = bool(q.get("touches_bug_line"))
        out.append({
            "pair": name,
            "problem": pair["problem"],
            "operator": pair["operator"],
            "bug_line": pair["bug_line"],
            "bug_rank_A": int(row.get("bug_rank_A") or 0),
            "in_guard_reach": in_guard_reach(rec, pair["bug_line"]),
            "statement_pointed": statement_pointed(pair.get("buggy", ""), pair["bug_line"], first_suspects(rec)),
            "status": rec.get("status", "MISSING"),
            "reason": rec.get("reason", ""),
            "pass_round": rec.get("pass_round") or "",
            "pass_round1": round1,
            "touches_bug_line": touches,
            "pass_round1_touching": round1 and touches,
            "exact": bool(q.get("exact")),
            "lines_changed": len(q.get("changed", [])),
            "api_calls": rec.get("api_calls", 0),
            "iterations": sum(1 for it in rec.get("iterations", []) if not it.get("baseline")),
            "rollbacks": rec.get("rollbacks", 0),
            "elapsed": rec.get("elapsed_seconds", 0),
            "escalated": bool(rec.get("escalated")),
            "timeouts_round1": t[1],
            "timeouts_round2": t[2],
        })
    return out


def _metric_line(label: str, flags: list, by_problem: dict) -> str:
    n, k = len(flags), sum(flags)
    if not n:
        return f"{label}: kosong"
    lo, hi = g2.wilson(k, n)
    clo, chi = cluster_bootstrap(by_problem)
    return f"{label}: {k}/{n} ({k / n:.1%}); selang 95% Wilson {lo:.1%}-{hi:.1%}, per soal {clo:.1%}-{chi:.1%}"


def format_report(checks: list, details: list, pairs: dict, title: str = "Fase 8: sampel utama DENGAN Agent A (heldout)") -> str:
    L = [title, "=" * 60, "Cek validitas run:"]
    for cid, ok, note in checks:
        L.append(f"[{'LULUS' if ok else 'GAGAL'}] V{cid[1:]}: {note}")
    valid = all(c[1] for c in checks)
    L.append(f"KEPUTUSAN: {'RUN VALID' if valid else 'RUN NOT VALID; the numbers below must not be quoted yet'}")

    def by_problem(field):
        g = defaultdict(list)
        for d in details:
            g[d["problem"]].append(bool(d[field]))
        return g

    L += ["", "Metrik utama (bug sintetis, 8 jenis operator, modul kecil):", "-" * 60]
    L.append(_metric_line("M1 PASS di ronde 1           ", [d["pass_round1"] for d in details], by_problem("pass_round1")))
    L.append(_metric_line("M2 PASS ronde 1 + baris bug  ", [d["pass_round1_touching"] for d in details], by_problem("pass_round1_touching")))

    passed = [d for d in details if d["status"] == "PASS"]
    L += ["", "Secondary metrics (not merged with the primary metric):"]
    L.append(f"  PASS di ronde 2 (eskalasi)   : {sum(1 for d in passed if d['pass_round'] == 2)}/{len(details)}")
    L.append(f"  PASS total                   : {len(passed)}/{len(details)}")
    if passed:
        L.append(f"  PASS menyentuh baris bug     : {sum(d['touches_bug_line'] for d in passed)}/{len(passed)}")
        L.append(f"  PASS sama persis kunci jawaban: {sum(d['exact'] for d in passed)}/{len(passed)}")
        L.append(f"  PASS mengubah 1 baris        : {sum(d['lines_changed'] == 1 for d in passed)}/{len(passed)}")

    def table(title, keyf, order=None):
        g = defaultdict(lambda: [0, 0, 0])
        for d in details:
            row = g[keyf(d)]
            row[0] += d["pass_round1"]
            row[1] += d["pass_round1_touching"]
            row[2] += 1
        L.extend(["", f"{title} (M1 / M2 / N):"])
        for key in order or sorted(g):
            if key in g:
                L.append(f"  {key:<26} {g[key][0]} / {g[key][1]} / {g[key][2]}")

    table("Per operator", lambda d: d["operator"])
    table("Per peringkat baris bug di Agent A", lambda d: g2.rank_bucket(d["bug_rank_A"]),
          ["1", "2-3", "4-10", "not in top-10"])
    table("Per jangkauan guard ronde 1", lambda d: "terjangkau" if d["in_guard_reach"] else "di luar jangkauan")
    table("Statement bug ditunjuk Agent A (analisis sekunder K4)", lambda d: "ditunjuk" if d["statement_pointed"] else "tidak ditunjuk")

    if details:
        times = [d["elapsed"] for d in details]
        ending = Counter(f"{d['status']} ({d['reason']})" for d in details)
        L += ["", "Biaya dan gangguan:"]
        L.append(f"  panggilan AI : total {sum(d['api_calls'] for d in details)}, maks {max(d['api_calls'] for d in details)}")
        L.append(f"  iterasi      : total {sum(d['iterations'] for d in details)}, rollback {sum(d['rollbacks'] for d in details)}")
        L.append(f"  timeout      : ronde 1 {sum(d['timeouts_round1'] for d in details)}, ronde 2 {sum(d['timeouts_round2'] for d in details)}")
        L.append(f"  eskalasi     : {sum(d['escalated'] for d in details)} pasangan")
        L.append(f"  LIMIT sebelum ronde 2: {sum(1 for d in details if d['status'] == 'LIMIT' and not d['escalated'])} pasangan")
        L.append(f"  waktu/pasang : median {statistics.median(times):.1f}s, maks {max(times):.1f}s, total {sum(times) / 60:.1f} menit")
        L.append("  akhir run    : " + "; ".join(f"{k} = {v}" for k, v in sorted(ending.items())))

    odd = [d for d in passed if not d["touches_bug_line"]]
    if odd:
        L += ["", "PERIKSA MANUAL, PASS tanpa menyentuh baris bug (jangan dihitung bukti, jangan langsung dibuang):"]
        L += [f"  {d['pair']}: ronde {d['pass_round']}, bug L{d['bug_line']}" for d in odd]
    not_exact = [d for d in passed if d["touches_bug_line"] and not d["exact"]]
    if not_exact:
        L += ["", "PERIKSA MANUAL, PASS menyentuh baris bug tapi beda dari kunci jawaban:"]
        L += [f"  {d['pair']}: ronde {d['pass_round']}, {d['lines_changed']} baris berubah" for d in not_exact]
    return "\n".join(L) + "\n"


def write_detail(path: Path, details: list) -> None:
    with path.open("w", newline="", encoding="utf-8") as f:
        w = csv.DictWriter(f, fieldnames=DETAIL_FIELDS)
        w.writeheader()
        w.writerows(details)


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument("--out", required=True)
    ap.add_argument("--manifest", required=True)
    ap.add_argument("--replay", default="")
    ap.add_argument("--title", default="Fase 8: sampel utama DENGAN Agent A (heldout)")
    args = ap.parse_args()
    out_dir = Path(args.out)
    names = g2.read_manifest(Path(args.manifest))
    checks, rows, recs, pairs, quality = g2.evaluate(out_dir, names, Path(args.replay) if args.replay else None)
    details = detail_rows(names, rows, recs, pairs, quality)
    text = format_report(checks, details, pairs, title=args.title)
    (out_dir / "phase8_report.txt").write_text(text, encoding="utf-8")
    write_detail(out_dir / "phase8_detail.csv", details)
    print(text)
    if not all(c[1] for c in checks):
        sys.exit(1)


if __name__ == "__main__":
    main()
