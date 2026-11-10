"""Pilih sampel fase 8 secara deterministik (aturan: Documentation/Week 8/Rencana.md §3).

Menulis eval/phase8_pairs.txt: 40 pasangan heldout, maks 2 per soal, berstrata per
operator, seed 42. Fase 9 wajib memakai berkas yang sama.

Pemilihan hanya melihat nama soal dan operator. Peringkat Agent A dan hasil run
tidak boleh dipakai di sini, karena akan membuat sampel menguntungkan salah satu kelompok.

  python scripts/select_phase8_pairs.py
"""

from __future__ import annotations

import json
import random
import re
from collections import Counter, defaultdict
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
DATA = ROOT / "data" / "injected"
MANIFEST = ROOT / "eval" / "phase8_pairs.txt"

HELDOUT_MIN = 128  # batas split heldout resmi (Prob128-156)
N_PAIRS = 40
SEED = 42
MAX_PER_PROBLEM = 2
# Pasangan heldout yang sudah pernah dijalankan dengan AI sebelum sampel ini dikunci.
# Yang dibuang pasangannya, bukan seluruh soalnya: membuang 6 soal itu menghilangkan
# 19 dari 25 pasangan op_swap dan 31 dari 59 cmp_flip, dua operator terlemah Agent A.
USED_PAIRS = {
    "Prob141_count_clock__if_negate__L38",
    "Prob142_lemmings2__cmp_flip__L33",
    "Prob144_conwaylife__op_swap__L25",
    "Prob150_review2015_fsmonehot__op_swap__L23",
    "Prob151_review2015_fsm__posedge_to_negedge__L35",
    "Prob155_lemmings4__cmp_flip__L33",
}


def problem_number(problem: str) -> int:
    return int(re.match(r"Prob(\d+)", problem).group(1))


def load_pool() -> list:
    rows = []
    for p in sorted(DATA.glob("*.json")):
        d = json.loads(p.read_text(encoding="utf-8"))
        if problem_number(d["problem"]) >= HELDOUT_MIN and p.stem not in USED_PAIRS:
            rows.append({"name": p.stem, "problem": d["problem"], "operator": d["operator"]})
    return rows


def allocate_proportional(counts: dict, n: int) -> dict:
    """Tiap operator minimal 1 kursi, sisanya proporsional (sisa pembagian terbesar).

    Sengaja tidak memakai `allocate` milik GATE 2: aturan "operator kecil dapat tepat
    1 kursi" di sana bisa mengurangi jatah operator yang lemah bagi Agent A.
    """
    if n < len(counts):
        raise ValueError(f"{n} kursi tidak cukup untuk {len(counts)} operator")
    total = sum(counts.values())
    quota = {op: c * n / total for op, c in counts.items()}
    seats = {op: max(1, int(q)) for op, q in quota.items()}
    # Operator yang kursinya sudah melebihi kuota (kena jatah minimum) tidak ikut sisa.
    below_quota = [op for op in counts if seats[op] < quota[op]]
    by_remainder = sorted(below_quota, key=lambda op: (-(quota[op] - seats[op]), op))
    for op in by_remainder[: max(0, n - sum(seats.values()))]:
        seats[op] += 1
    # Jatah minimum 1 bisa membuat total lewat dari n: kurangi dari yang paling kelebihan.
    while sum(seats.values()) > n:
        op = max((o for o in seats if seats[o] > 1), key=lambda o: (seats[o] - quota[o], o))
        seats[op] -= 1
    return seats


def select(rows: list, n: int = N_PAIRS, seed: int = SEED, cap: int = MAX_PER_PROBLEM) -> list:
    by_op = defaultdict(list)
    for r in rows:
        by_op[r["operator"]].append(r)
    seats = allocate_proportional({op: len(v) for op, v in by_op.items()}, n)
    rng = random.Random(seed)
    used = Counter()
    chosen = []
    # Operator tersedikit dulu supaya soalnya tidak keburu terpakai operator besar.
    for op in sorted(seats, key=lambda o: (len(by_op[o]), o)):
        pool = sorted(by_op[op], key=lambda r: r["name"])
        rng.shuffle(pool)
        for _ in range(seats[op]):
            # Soal yang paling jarang terpakai didahulukan, supaya soal sebanyak mungkin terwakili.
            options = [r for r in pool if used[r["problem"]] < cap and r not in chosen]
            if not options:
                raise RuntimeError(f"operator {op}: pasangan habis sebelum {seats[op]} kursi terisi")
            pick = min(options, key=lambda r: used[r["problem"]])
            used[pick["problem"]] += 1
            chosen.append(pick)
    return sorted(chosen, key=lambda r: r["name"])


def main() -> None:
    pool = load_pool()
    chosen = select(pool)
    header = [
        f"Sampel fase 8 dan 9. Dibuat scripts/select_phase8_pairs.py, seed {SEED}.",
        f"Split heldout tanpa {len(USED_PAIRS)} pasangan bekas run. Maks {MAX_PER_PROBLEM} pasangan per soal.",
        "Dipilih tanpa melihat peringkat Agent A atau hasil run. Jangan diedit manual.",
    ]
    body = [f"# {h}" for h in header] + [r["name"] for r in chosen]
    MANIFEST.write_text("\n".join(body) + "\n", encoding="utf-8")
    print(f"pool: {len(pool)} pasangan, {len({r['problem'] for r in pool})} soal, operator {dict(Counter(r['operator'] for r in pool).most_common())}")
    print(f"sampel: {len(chosen)} pasangan, {len({r['problem'] for r in chosen})} soal, operator {dict(Counter(r['operator'] for r in chosen).most_common())}")
    print(f"pasangan per soal: {sorted(Counter(r['problem'] for r in chosen).values())}")


if __name__ == "__main__":
    main()
