"""Bandingkan rekaman run (laptop, results/v3/<asal>) dengan replay DGX (results/dgx_replay/<nama>).
Diabaikan: waktu (seconds/time), path, penanda `cached` (run asli memanggil model, replay dari cache), dan field F4 (expanded/repeat) kalau tidak ada di rekaman lama."""
import csv, json, re, sys
from pathlib import Path
IGN = re.compile(r"^cached$|second|time|elapsed|path|log_file|work", re.I)
def norm(x, ref=None):
    if isinstance(x, dict):
        return {k: norm(v, ref.get(k) if isinstance(ref, dict) else None) for k, v in x.items()
                if not IGN.search(k) and not (k in ("expanded", "repeat") and isinstance(ref, dict) and k not in ref)}
    if isinstance(x, list):
        return [norm(v, ref[i] if isinstance(ref, list) and i < len(ref) else None) for i, v in enumerate(x)]
    return x
total = 0
for name, src in [a.split("=") for a in sys.argv[1:]]:
    a, b = Path("results/v3") / src, Path("results/dgx_replay") / name
    same = diff = missing = 0; ex = []
    for fb in sorted(b.glob("*/run_*.json")):
        fa = a / fb.parent.name / fb.name
        if not fa.exists(): missing += 1; continue
        ja, jb = json.loads(fa.read_text(encoding="utf-8")), json.loads(fb.read_text(encoding="utf-8"))
        if norm(ja, ja) == norm(jb, ja): same += 1
        else: diff += 1; ex.append(f"{fb.parent.name}/{fb.name}")
    ra = {(r["tier"], r["condition"], r["pair"]): r for r in csv.DictReader((a / "summary.csv").open(encoding="utf-8"))}
    rb = {(r["tier"], r["condition"], r["pair"]): r for r in csv.DictReader((b / "summary.csv").open(encoding="utf-8"))}
    keys = [k for k in next(iter(ra.values())) if k != "seconds"]
    cdiff = sum(1 for k in rb if k not in ra or any(ra[k][c] != rb[k][c] for c in keys))
    print(f"{name}: rekaman identik {same}, beda {diff}, tak ada di laptop {missing}; summary {len(rb)}/{len(ra)} baris, beda {cdiff}", ex[:5])
    total += diff + missing + cdiff
print("TOTAL_BEDA", total)
