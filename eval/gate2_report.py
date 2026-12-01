"""GATE 2 report: automatic criteria checks + result summary.

Criteria: the removed v1 GATE 2 plan (see Documentation/ARCHIVE.md) §5. Only reads run records and
the answer key for analysis; does not call the AI.

  python eval/gate2_report.py --out results/gate2 --manifest eval/gate2_pairs.txt
  python eval/gate2_report.py --out results/gate2 --manifest eval/gate2_pairs.txt --replay <replay folder>

Output is written to <out>/gate2_report.txt. Exit code 1 if any criterion fails.
"""

from __future__ import annotations

import argparse
import csv
import json
import math
import statistics
import sys
import tempfile
from collections import defaultdict
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT))

from src.agent_b_fixer import guard_check  # noqa: E402
from src.agent_c_validator import Validator  # noqa: E402
from tools import tb_guard  # noqa: E402

MAX_API = 15
MAX_ITERS_PER_ROUND = 5
MAX_SECONDS = 900
# The last call already in flight is not cut off: 2 attempts x 300 s.
LAST_CALL_ALLOWANCE = 600


def wilson(k: int, n: int, z: float = 1.96) -> tuple:
    """95% confidence interval for a proportion. Still sensible when k=0 or k=n."""
    if n == 0:
        return (0.0, 0.0)
    p = k / n
    den = 1 + z * z / n
    mid = (p + z * z / (2 * n)) / den
    half = z * math.sqrt(p * (1 - p) / n + z * z / (4 * n * n)) / den
    return (max(0.0, mid - half), min(1.0, mid + half))


def read_manifest(path: Path) -> list:
    lines = (l.split("#", 1)[0].strip() for l in path.read_text(encoding="utf-8").splitlines())
    return [l for l in lines if l]


def read_csv(path: Path) -> dict:
    with path.open(encoding="utf-8", newline="") as f:
        return {r["pair"]: r for r in csv.DictReader(f)}


def _norm(text: str) -> list:
    return [l.strip() for l in text.splitlines() if l.strip()]


def patch_quality(pair: dict, cand_text: str) -> dict:
    """Compare the final candidate with the original broken code and the answer key."""
    changed, _outside, _structural = guard_check(pair["buggy"], cand_text, [], tol=0)
    return {
        "changed": changed,
        "touches_bug_line": pair["bug_line"] in changed,
        "exact": _norm(cand_text) == _norm(pair["fixed"]),
    }


def rank_bucket(rank: int) -> str:
    if rank == 0:
        return "not in top-10"
    if rank == 1:
        return "1"
    return "2-3" if rank <= 3 else "4-10"


def evaluate(out_dir: Path, names: list, replay_dir: Path = None, check_guard=None) -> tuple:
    """Return (list of (id, passed, note), rows, records, pairs, quality per PASS pair)."""
    rows = read_csv(out_dir / "batch_summary.csv")
    recs, pairs = {}, {}
    for name in names:
        pairs[name] = json.loads((ROOT / "data" / "injected" / f"{name}.json").read_text(encoding="utf-8"))
        p = out_dir / f"orch_{name}.json"
        if p.exists():
            recs[name] = json.loads(p.read_text(encoding="utf-8"))

    # G1
    missing = [n for n in names if n not in rows or n not in recs]
    bad = [n for n in names if n in rows and (rows[n]["status"] not in ("PASS", "FAIL", "LIMIT") or rows[n]["reason"] == "api_unavailable")]
    g1 = (not missing and not bad, f"selesai {len(names) - len(missing) - len(bad)}/{len(names)}; hilang={missing}; bermasalah={bad}")

    # G2
    tampered = [n for n, r in recs.items() if r["status"] == "TAMPERED"]
    changed = (check_guard or tb_guard.verify)()
    g2 = (not tampered and not changed, f"TAMPERED={len(tampered)}; berkas berubah={len(changed)}")

    # G3
    over = []
    for n, r in recs.items():
        per_round = defaultdict(int)
        for it in r["iterations"]:
            if not it.get("baseline"):
                per_round[it.get("round", 1)] += 1
        if r["api_calls"] > MAX_API or max(per_round.values(), default=0) > MAX_ITERS_PER_ROUND or r["elapsed_seconds"] > MAX_SECONDS + LAST_CALL_ALLOWANCE:
            over.append(n)
    max_api = max((r["api_calls"] for r in recs.values()), default=0)
    max_t = max((r["elapsed_seconds"] for r in recs.values()), default=0)
    g3 = (not over, f"melanggar={over}; api maks={max_api}; waktu maks={max_t}s")

    # G4: simulate every PASS candidate again in a new folder
    quality, not_repro = {}, []
    with tempfile.TemporaryDirectory() as tmp:
        val = Validator(workdir=Path(tmp))
        for n, r in recs.items():
            if r["status"] != "PASS":
                continue
            d = pairs[n]
            cand = Path(r["best_candidate_path"])
            if not cand.exists():
                not_repro.append(f"{n} (kandidat hilang)")
                continue
            tb = ROOT / "Dataset" / "patched" / f"{d['problem']}_test.sv"
            ref = ROOT / "Dataset" / "patched" / f"{d['problem']}_ref.sv"
            if val.validate(str(cand), str(tb), ref_v_path=str(ref)).status != "PASS":
                not_repro.append(n)
            quality[n] = patch_quality(d, cand.read_text(encoding="utf-8"))
    n_pass = sum(1 for r in recs.values() if r["status"] == "PASS")
    g4 = (not not_repro, f"{n_pass - len(not_repro)}/{n_pass} kandidat PASS tetap PASS; gagal={not_repro}")

    # G5
    if replay_dir is None:
        g5 = (False, "belum dijalankan (--replay)")
    else:
        rep = read_csv(replay_dir / "batch_summary.csv")
        broken = [n for n, r in recs.items() if r["status"] == "PASS" and (n not in rep or rep[n]["status"] != "PASS" or int(rep[n]["api_calls"] or 0) != 0)]
        g5 = (not broken, f"{n_pass - len(broken)}/{n_pass} PASS terulang dengan 0 panggilan AI; gagal={broken}")

    checks = [("G1 jalan sendiri", *g1), ("G2 anti-curang", *g2), ("G3 batas keras", *g3), ("G4 simulasi ulang", *g4), ("G5 replay", *g5)]
    return checks, rows, recs, pairs, quality


def format_report(names, checks, rows, recs, pairs, quality, stress: bool = False) -> str:
    L = ["GATE 2 - sampel stres (bukan penentu gate)" if stress else "GATE 2", "=" * 60]
    for cid, ok, note in checks:
        if stress and cid.startswith("G5"):
            continue
        L.append(f"[{'LULUS' if ok else 'GAGAL'}] {cid}: {note}")
    if not stress:
        L.append(f"KEPUTUSAN: {'GATE 2 LULUS' if all(c[1] for c in checks) else 'GATE 2 BELUM LULUS'}")

    n = len(names)
    k = sum(1 for x in names if recs.get(x, {}).get("status") == "PASS")
    k1 = sum(1 for x in names if recs.get(x, {}).get("pass_round") == 1)
    lo, hi = wilson(k, n)
    L += ["", "Hasil (bukan syarat gate; split dev, optimistis, jangan dikutip sebagai akurasi)", "-" * 60]
    L.append(f"PASS total   : {k}/{n} ({k / n:.1%}), selang 95% {lo:.1%}-{hi:.1%}" if n else "kosong")
    L.append(f"PASS ronde 1 : {k1}/{n} (murni top-10 Agent A)")

    def group(title, keyf, order=None):
        g = defaultdict(lambda: [0, 0])
        for x in names:
            key = keyf(x)
            g[key][1] += 1
            g[key][0] += recs.get(x, {}).get("status") == "PASS"
        L.extend(["", title])
        for key in order or sorted(g):
            if key in g:
                L.append(f"  {key:<26} {g[key][0]}/{g[key][1]}")

    group("Per operator:", lambda x: pairs[x]["operator"])
    group("Per peringkat baris bug di Agent A:", lambda x: rank_bucket(int(rows[x].get("bug_rank_A") or 0)) if x in rows else "?",
          ["1", "2-3", "4-10", "not in top-10", "?"])

    rs = [recs[x] for x in names if x in recs]
    if rs:
        iters = [sum(1 for i in r["iterations"] if not i.get("baseline")) for r in rs]
        times = [r["elapsed_seconds"] for r in rs]
        L += ["", "Biaya:"]
        L.append(f"  iterasi      : total {sum(iters)}, median {statistics.median(iters)}, maks {max(iters)}; lulus di iterasi 1: {sum(1 for r in rs if r['status'] == 'PASS' and sum(1 for i in r['iterations'] if not i.get('baseline')) == 1)}")
        L.append(f"  panggilan AI : total {sum(r['api_calls'] for r in rs)}, maks {max(r['api_calls'] for r in rs)}")
        L.append(f"  rollback     : total {sum(r['rollbacks'] for r in rs)}, pada {sum(1 for r in rs if r['rollbacks'])} pasangan")
        L.append(f"  eskalasi     : {sum(1 for r in rs if r.get('escalated'))} pasangan")
        L.append(f"  gangguan AI  : {sum(r.get('infra_errors', 0) for r in rs)} kali")
        L.append(f"  waktu/pasang : median {statistics.median(times):.1f}s, maks {max(times):.1f}s, total {sum(times) / 60:.1f} menit; <60s: {sum(1 for t in times if t < 60)}/{len(times)}")

    if quality:
        L += ["", "Mutu patch (kandidat PASS vs kode rusak asli):"]
        L.append(f"  sama persis dengan kunci jawaban : {sum(q['exact'] for q in quality.values())}/{len(quality)}")
        L.append(f"  menyentuh baris bug              : {sum(q['touches_bug_line'] for q in quality.values())}/{len(quality)}")
        L.append(f"  mengubah 1 baris saja            : {sum(len(q['changed']) == 1 for q in quality.values())}/{len(quality)}")
        odd = [x for x, q in quality.items() if not q["touches_bug_line"]]
        if odd:
            L.append("  PERIKSA MANUAL, PASS tanpa menyentuh baris bug:")
            L += [f"    {x}: bug L{pairs[x]['bug_line']}, berubah {quality[x]['changed']}" for x in odd]

    fails = [x for x in names if recs.get(x, {}).get("status") != "PASS"]
    if fails:
        L += ["", "Tidak PASS:"]
        for x in fails:
            r = recs.get(x)
            L.append(f"  {x}: {r['status']} ({r['reason']}), api={r['api_calls']}, rank={rows[x].get('bug_rank_A')}" if r else f"  {x}: tidak ada rekaman")
    return "\n".join(L) + "\n"


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument("--out", required=True)
    ap.add_argument("--manifest", required=True)
    ap.add_argument("--replay", default="")
    ap.add_argument("--stress", action="store_true", help="sampel stres: ringkasan saja, tanpa keputusan gate")
    args = ap.parse_args()
    out_dir = Path(args.out)
    names = read_manifest(Path(args.manifest))
    checks, rows, recs, pairs, quality = evaluate(out_dir, names, Path(args.replay) if args.replay else None)
    text = format_report(names, checks, rows, recs, pairs, quality, stress=args.stress)
    (out_dir / "gate2_report.txt").write_text(text, encoding="utf-8")
    print(text)
    if not args.stress and not all(c[1] for c in checks):
        sys.exit(1)


if __name__ == "__main__":
    main()
