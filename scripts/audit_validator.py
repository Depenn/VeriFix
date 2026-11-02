"""Audit: berapa kode rusak yang dinilai PASS oleh aturan Agent C lama?

Semua `buggy` di data/injected disimulasikan sekali, lalu log yang sama
dinilai dengan dua aturan:
  lama : PASS kalau log memuat "no mismatches" atau "mismatches: 0" (sebelum 2 Nov 2026)
  baru : PASS hanya kalau "Mismatches: 0 in N samples" (src/agent_c_validator.py)

Setiap kode di sini terbukti salah saat dataset dibangun (mismatch > 0),
jadi setiap PASS adalah PASS palsu.

  python scripts/audit_validator.py
Keluaran: results/audit_validator.csv
"""

from __future__ import annotations

import csv
import json
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT))

from src.agent_c_validator import Validator  # noqa: E402


def old_rule(log: str) -> bool:
    low = log.lower()
    return "no mismatches" in low or "mismatches: 0" in low


def main() -> None:
    work = ROOT / "work" / "audit_validator"
    v = Validator(workdir=work / "sim")
    rows = []
    pairs = sorted((ROOT / "data" / "injected").glob("*.json"))
    for i, p in enumerate(pairs, 1):
        d = json.loads(p.read_text(encoding="utf-8"))
        dut = work / "dut.v"
        dut.parent.mkdir(parents=True, exist_ok=True)
        dut.write_text(d["buggy"], encoding="utf-8")
        r = v.validate(
            str(dut),
            str(ROOT / "Dataset" / "patched" / f"{d['problem']}_test.sv"),
            ref_v_path=str(ROOT / "Dataset" / "patched" / f"{d['problem']}_ref.sv"),
        )
        log = Path(r.sim_log).read_text(encoding="utf-8", errors="ignore") if r.sim_log else ""
        rows.append({
            "pair": p.stem, "operator": d["operator"],
            "old_verdict": "PASS" if old_rule(log) else "FAIL",
            "new_verdict": r.status, "mismatches": r.mismatches,
        })
        if i % 100 == 0:
            print(f"{i}/{len(pairs)}", flush=True)

    out = ROOT / "results" / "audit_validator.csv"
    with out.open("w", newline="", encoding="utf-8") as f:
        w = csv.DictWriter(f, fieldnames=list(rows[0].keys()))
        w.writeheader()
        w.writerows(rows)

    n = len(rows)
    old_pass = [r for r in rows if r["old_verdict"] == "PASS"]
    new_pass = [r for r in rows if r["new_verdict"] == "PASS"]
    print(f"kode rusak             : {n}")
    print(f"PASS palsu aturan lama : {len(old_pass)} ({len(old_pass) / n * 100:.1f}%)")
    print(f"PASS palsu aturan baru : {len(new_pass)}")
    probs = sorted({r['pair'].split('__')[0] for r in old_pass})
    print(f"soal terdampak         : {len(probs)}")


if __name__ == "__main__":
    main()
