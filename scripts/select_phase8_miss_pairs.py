"""Pilih kelompok sekunder fase 8: pasangan yang baris bug-nya di luar top-10 Agent A.

Aturan: Documentation/Week 8/Rencana.md §3 (keputusan K1). Menulis
eval/phase8_miss_pairs.txt: 10 pasangan heldout, maks 2 per soal, berstrata per operator,
seed 42, tidak bertumpang tindih dengan sampel utama atau pasangan bekas run.

Peringkat Agent A sengaja dipakai di sini, karena kelompok ini memang didefinisikan olehnya.
Kelompok ini tidak digabung dengan sampel utama. Hasil model tidak dipakai untuk memilih.

  python scripts/select_phase8_miss_pairs.py
"""

from __future__ import annotations

import json
import sys
from collections import Counter
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT))

from scripts import select_phase8_pairs as main_sample  # noqa: E402
from src.agent_a_localizer import Localizer  # noqa: E402

MANIFEST = ROOT / "eval" / "phase8_miss_pairs.txt"
N_PAIRS = 10


def load_miss_pool() -> list:
    """Pool utama yang baris bug-nya di luar top-10, tanpa yang sudah masuk sampel utama."""
    pool = main_sample.load_pool()
    taken = {r["name"] for r in main_sample.select(pool)}
    localizer = Localizer()
    rows = []
    for r in pool:
        if r["name"] in taken:
            continue
        d = json.loads((main_sample.DATA / f"{r['name']}.json").read_text(encoding="utf-8"))
        if d["bug_line"] not in {s.line for s in localizer.localize_text(d["buggy"])}:
            rows.append(r)
    return rows


def select_miss(rows: list) -> list:
    return main_sample.select(rows, n=N_PAIRS, seed=main_sample.SEED, cap=main_sample.MAX_PER_PROBLEM)


def main() -> None:
    pool = load_miss_pool()
    chosen = select_miss(pool)
    header = [
        f"Kelompok sekunder fase 8 dan 9: baris bug di luar top-10 Agent A. Dibuat scripts/select_phase8_miss_pairs.py, seed {main_sample.SEED}.",
        "Jangan digabung dengan eval/phase8_pairs.txt dan jangan diedit manual.",
    ]
    body = [f"# {h}" for h in header] + [r["name"] for r in chosen]
    MANIFEST.write_text("\n".join(body) + "\n", encoding="utf-8")
    print(f"pool: {len(pool)} pasangan, {len({r['problem'] for r in pool})} soal")
    print(f"sampel: {len(chosen)} pasangan, {len({r['problem'] for r in chosen})} soal, operator {dict(Counter(r['operator'] for r in chosen).most_common())}")
    print("\n".join(r["name"] for r in chosen))


if __name__ == "__main__":
    main()
