"""F6 final judge robustness test (user decision 27 Nov, Documentation/F6/Pelaksanaan.md).

Problem: `src/final_judge.py` (frozen) returns TAK-TAHU when Yosys exceeds the 300-second wall clock,
so the verdict can depend on machine load. This script re-judges EVERY F6 PASS with formal
**without a wall-clock limit** (the step limit MAX_STEPS = 24 stays), without changing frozen files:
`final_judge.formal_equiv` is wrapped with timeout=None at runtime.

The official F6 numbers still come from f6_report.py. This script's results are reported separately.

**Shared machine (DGX, 27 Nov):** without a time limit, one Yosys process on a long module can use >14 GB.
With 12 workers, the 121 GB of RAM filled up. So this script must be run with a per-process memory limit
and few workers:
  nice -n 19 sh -c 'ulimit -v 16000000; python scripts/f6_robust_judge.py --out ... --workers 3'
Candidates that run out of memory become TAK-TAHU (reason in `formal_detail`). The memory limit does not
depend on machine load, unlike the wall-clock limit.

  python scripts/f6_robust_judge.py --out results/v3/f6_inti --workers 16
Output: <out>/judge_robust.json (verdict per pair) and <out>/f6_robust.md (cells and primary tests).
"""

from __future__ import annotations

import argparse
import csv
import functools
import json
import sys
import time
from concurrent.futures import ThreadPoolExecutor, as_completed
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT))

import src.final_judge as fj  # noqa: E402

fj.formal_equiv = functools.partial(fj.formal_equiv, timeout=None)

from scripts.f1_report import judge_row, mcnemar_exact, wilson  # noqa: E402
from scripts.f6_report import PRIMARY, TIER_ORDER, boot_diff  # noqa: E402


def plain(v):
    return v if isinstance(v, (str, int, float, bool, type(None))) else str(v)


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument("--out", required=True)
    ap.add_argument("--workers", type=int, default=3)
    args = ap.parse_args()
    out = ROOT / args.out
    rows = list(csv.DictReader((out / "summary.csv").open(encoding="utf-8", newline="")))
    cache_path = out / "judge_robust.json"
    done = json.loads(cache_path.read_text(encoding="utf-8")) if cache_path.exists() else {}
    key = lambda r: f"{r['tier']}|{r['condition']}|{r['pair']}"  # noqa: E731
    todo = [r for r in rows if r["passed"] == "True" and key(r) not in done]
    print(f"{len(todo)} PASS dinilai, {len(done)} dari cache", flush=True)

    def run(r):
        t0 = time.time()
        j = judge_row(out, r)
        return key(r), {**{k: plain(v) for k, v in j.items()}, "wall_seconds": round(time.time() - t0, 1)}

    with ThreadPoolExecutor(args.workers) as ex:
        for i, f in enumerate(as_completed([ex.submit(run, r) for r in todo]), 1):
            k, v = f.result()
            done[k] = v
            cache_path.write_text(json.dumps(done, indent=1, sort_keys=True), encoding="utf-8")
            print(f"[{i}/{len(todo)}] {k}: formal={v.get('formal')} fresh_ok={v.get('fresh_ok')} benar={v.get('benar')} {v['wall_seconds']}s", flush=True)

    ok = lambda t, c, p: bool(done.get(f"{t}|{c}|{p}", {}).get("benar"))  # noqa: E731
    tiers = [t for t in TIER_ORDER if any(r["tier"] == t for r in rows)]
    conds = [c for c in ("K0", "K1", "K3", "K4") if any(r["condition"] == c for r in rows)]
    md = ["| Tier | Kondisi | N | Lolos | Benar (tanpa batas waktu) | 95% | SETARA | BEDA | TAK-TAHU | Gagal stimulus baru |", "|---|---|---|---|---|---|---|---|---|---|"]
    for t in tiers:
        for c in conds:
            rs = [r for r in rows if r["tier"] == t and r["condition"] == c]
            if not rs:
                continue
            js = [done.get(key(r), {}) for r in rs if r["passed"] == "True"]
            b = sum(ok(t, c, r["pair"]) for r in rs)
            ci = wilson(b, len(rs))
            md.append(f"| {t} | {c} | {len(rs)} | {len(js)} | {b} | {ci[0]:.2f}–{ci[1]:.2f} | "
                      + " | ".join(str(sum(j.get("formal") == v for j in js)) for v in ("SETARA", "BEDA", "TAK-TAHU"))
                      + f" | {sum(j.get('fresh_ok') is False for j in js)} |")
    md += ["", "| Tier | Uji | Benar | Selisih (poin) | Selang bootstrap klaster 95% | Hanya kiri | Hanya kanan | McNemar p |", "|---|---|---|---|---|---|---|---|"]
    R = {(r["tier"], r["condition"], r["pair"]) for r in rows}
    for a, b in PRIMARY:
        for t in tiers:
            pairs = sorted({p for (tt, _, p) in R if tt == t and (t, a, p) in R and (t, b, p) in R})
            if not pairs:
                continue
            oa, ob = {p: ok(t, a, p) for p in pairs}, {p: ok(t, b, p) for p in pairs}
            na, nb = sum(oa[p] and not ob[p] for p in pairs), sum(ob[p] and not oa[p] for p in pairs)
            lo, hi = boot_diff(pairs, oa, ob)
            md.append(f"| {t} | {a} vs {b} | {sum(oa.values())} vs {sum(ob.values())} / {len(pairs)} | "
                      f"{round(100 * (sum(oa.values()) - sum(ob.values())) / len(pairs), 1)} | {lo} s.d. {hi} | {na} | {nb} | {mcnemar_exact(na, nb)} |")
    (out / "f6_robust.md").write_text("\n".join(md) + "\n", encoding="utf-8")
    print("\n".join(md))


if __name__ == "__main__":
    main()
