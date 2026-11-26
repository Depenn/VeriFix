"""Pilih pasangan uji tangga F4 (Documentation/F4/Rencana.md). Deterministik.

- Sumber: `data/stitched/X400_tune` (dev, Prob001-127), hanya yang lolos 4 pemeriksaan.
- Belum pernah dipakai untuk repair (F1, perluasan F1, cadangan, K3 dev).
- Dua lapis menurut Top-1 Agent A v3 beku di `eval/agent_a_v3_tune_eval.json`:
  `meleset` (fragmen peringkat 1 tidak memuat bug) dan `kena`. Lapis ditentukan dengan
  `bug_line` (kunci jawaban) HANYA untuk memilih; tidak pernah masuk prompt.
- 20 per lapis, maks 2 pasangan per soal di seluruh sampel, seed 20261126.

  python scripts/select_f4_pairs.py > eval/f4_pairs.txt
"""

from __future__ import annotations

import json
import random
from collections import Counter
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
SEED, PER_STRATUM, PER_PROBLEM = 20261126, 20, 2
USED = ["eval/f1_pairs.txt", "eval/f1_ext_pairs.txt", "eval/f1_reserve.txt", "eval/k3_dev_pairs.txt"]


def read_list(p: str):
    return {l.split("#")[0].strip() for l in (ROOT / p).read_text(encoding="utf-8").splitlines() if l.split("#")[0].strip()}


def main() -> None:
    man = json.loads((ROOT / "data/stitched/X400_tune/manifest.json").read_text(encoding="utf-8"))
    ok = {p["pair"] for p in man["pairs"] if p["ok"] and all(p["checks"].values())}
    used = set().union(*(read_list(u) for u in USED))
    rows = json.loads((ROOT / "eval/agent_a_v3_tune_eval.json").read_text(encoding="utf-8"))["rows"]
    rows = sorted((r for r in rows if r["pair"] in ok and r["pair"] not in used), key=lambda r: r["pair"])
    strata = {"meleset": [r for r in rows if r["v3"]["top1"] < 1], "kena": [r for r in rows if r["v3"]["top1"] >= 1]}
    rng = random.Random(SEED)
    per_problem: Counter = Counter()
    out = []
    for name in ("meleset", "kena"):  # lapis langka dulu, supaya batas per soal tidak menghabiskannya
        pool = list(strata[name])
        rng.shuffle(pool)
        k = 0
        for r in pool:
            prob = r["pair"].split("__")[0]
            if k == PER_STRATUM or per_problem[prob] >= PER_PROBLEM:
                continue
            per_problem[prob] += 1
            out.append((name, r))
            k += 1
    print(f"# F4 tangga: {len(out)} pasangan X400_tune dev, seed {SEED}, {PER_STRATUM}/lapis, maks {PER_PROBLEM}/soal")
    print(f"# kandidat: meleset {len(strata['meleset'])}, kena {len(strata['kena'])} (setelah buang {len(used)} yang sudah dipakai)")
    for name, r in out:
        print(f"{r['pair']}  # {name} {r['operator']}")


if __name__ == "__main__":
    main()
