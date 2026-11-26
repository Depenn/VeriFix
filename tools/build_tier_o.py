"""Bangun pasangan Tier O S (operator baru, `src/inject_o.py`) yang sudah divalidasi.

Aturan sama dengan `tools/build_dataset.py`: mutan hanya disimpan kalau kode benar
LOLOS, mutan bisa dikompilasi, dan testbench GAGAL dengan mismatch > 0.
Semua 156 soal dipakai: Tier O seluruhnya data uji (Blueprint v3 §5.4).

Keluaran: `data/injected_o/<soal>__<operator>__L<baris>.json` (skema sama dengan
`data/injected/`, ditambah `"tier": "O"`) dan `data/injected_o/manifest.json`.

  python tools/build_tier_o.py --clean
"""

from __future__ import annotations

import argparse
import hashlib
import json
import sys
from collections import Counter
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT))
sys.path.insert(0, str(ROOT / "tools"))

from build_dataset import DATA, simulate  # noqa: E402
from src.inject import diff_line, to_candidate  # noqa: E402
from src.inject_o import OPERATORS_O, mutate_o  # noqa: E402

OUT = ROOT / "data" / "injected_o"


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument("--clean", action="store_true")
    ap.add_argument("--filter", action="append", default=[])
    args = ap.parse_args()
    OUT.mkdir(parents=True, exist_ok=True)
    if args.clean:
        for f in OUT.glob("*.json"):
            f.unlink()
    problems = sorted({p.name[:-len("_ref.sv")] for p in DATA.glob("*_ref.sv")})
    if args.filter:
        problems = [p for p in problems if any(f in p for f in args.filter)]
    stats, kept = Counter(), Counter()
    files = {}
    for n, prob in enumerate(problems, 1):
        ref, test = DATA / f"{prob}_ref.sv", DATA / f"{prob}_test.sv"
        if not test.exists():
            continue
        base = to_candidate(ref.read_text(encoding="utf-8", errors="replace"))
        st, _, _, _ = simulate(ref, test, base, f"O_{prob}__base")
        if st != "PASS":
            stats["skip_baseline"] += 1
            continue
        here = 0
        for k, mut in enumerate(mutate_o(base)):
            if diff_line(base, mut.text) != mut.line:
                stats["discard_multi_line"] += 1
                continue
            st, bad, total, _ = simulate(ref, test, mut.text, f"O_{prob}__{mut.name}__{k}")
            if st == "FAIL" and bad > 0:
                rec = {
                    "problem": prob, "operator": mut.name, "description": mut.description, "tier": "O",
                    "bug_line": mut.line, "detail": mut.detail, "mismatches": bad, "samples": total,
                    "reference": str(ref.relative_to(ROOT)), "testbench": str(test.relative_to(ROOT)),
                    "buggy": mut.text, "fixed": base,
                }
                name = f"{prob}__{mut.name}__L{mut.line}.json"
                (OUT / name).write_text(json.dumps(rec, indent=2), encoding="utf-8", newline="\n")
                files[name] = hashlib.sha256((OUT / name).read_bytes()).hexdigest()
                kept[mut.name] += 1
                here += 1
            else:
                stats[f"discard_{st.lower()}"] += 1
        print(f"[{n}/{len(problems)}] {prob}: {here} pasangan", flush=True)
    manifest = {"operators": list(OPERATORS_O), "kept": sum(kept.values()), "per_operator": dict(kept),
                "discarded": dict(stats), "sha256": dict(sorted(files.items()))}
    (OUT / "manifest.json").write_text(json.dumps(manifest, indent=2), encoding="utf-8", newline="\n")
    print(json.dumps({k: v for k, v in manifest.items() if k != "sha256"}, indent=2))


if __name__ == "__main__":
    main()
