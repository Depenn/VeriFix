"""Select the F6 sample according to `Documentation/F5/Rencana.md` §3. Deterministic.

Core (S, X150, X400 heldout): intersection of heldout pairs that are valid in all three tiers,
sorted by name, shuffled with seed 5150, taken in order with at most 2 per problem up to 40.
No stratification of any kind.

Tier O (S, X400): per operator (registry order), pairs sorted by name, shuffled
with seed 5151, tried in order: taken if the limit of 2 per problem is not full AND its
X400 build (seed 42, same as the other X tiers) passes 4 checks. Stops at 5.
OX400 builds are written to `data/stitched/OX400/` + `manifest.json` (everything tried).

Output: eval/f6_inti_pairs.txt, eval/f6_o_pairs.txt, eval/f6_benchmark_sha256.json.

  python scripts/select_f6_pairs.py
"""

from __future__ import annotations

import hashlib
import json
import random
import re
import sys
from collections import Counter
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT))

import tools.build_tier_x as btx  # noqa: E402
from src.agent_c_validator import Validator  # noqa: E402
from src.inject_o import OPERATORS_O  # noqa: E402

N_INTI, SEED_INTI = 40, 5150
N_PER_OP, SEED_O = 5, 5151
PER_PROBLEM = 2


def prob_no(name: str) -> int:
    return int(re.match(r"Prob(\d+)", name).group(1))


def ok_pairs(manifest: Path) -> dict:
    m = json.loads(manifest.read_text(encoding="utf-8"))
    return {p["pair"]: p for p in m["pairs"] if p.get("ok") and all(p.get("checks", {}).values())}


def sha(p: Path) -> str:
    return hashlib.sha256(p.read_bytes()).hexdigest()


def select_inti():
    s = sorted(p.stem for p in (ROOT / "data" / "injected").glob("Prob*.json") if prob_no(p.stem) >= 128)
    x150 = ok_pairs(ROOT / "data" / "stitched" / "X150_heldout" / "manifest.json")
    x400 = ok_pairs(ROOT / "data" / "stitched" / "X400_heldout" / "manifest.json")
    cand = [p for p in s if p in x150 and p in x400]
    rng = random.Random(SEED_INTI)
    rng.shuffle(cand)
    per, out = Counter(), []
    for p in cand:
        prob = p.split("__")[0]
        if per[prob] >= PER_PROBLEM:
            continue
        per[prob] += 1
        out.append(p)
        if len(out) == N_INTI:
            break
    stats = {"heldout_S": len(s), "ok_X150": sum(p in x150 for p in s), "ok_X400": sum(p in x400 for p in s),
             "ok_all_three": len(cand), "selected": len(out)}
    return out, stats, x150, x400


def select_o():
    btx.INJECTED = ROOT / "data" / "injected_o"
    out_root = ROOT / "data" / "stitched" / "OX400"
    out_root.mkdir(parents=True, exist_ok=True)
    work = ROOT / "work" / "stitch_o"
    v = Validator(workdir=work / "_validator")
    allp = sorted(p.stem for p in (ROOT / "data" / "injected_o").glob("Prob*.json"))
    rng = random.Random(SEED_O)
    per, chosen, tried = Counter(), [], []
    for op in OPERATORS_O:
        pool = [p for p in allp if p.split("__")[1] == op]
        rng.shuffle(pool)
        k = 0
        for p in pool:
            if k == N_PER_OP:
                break
            prob = p.split("__")[0]
            if per[prob] >= PER_PROBLEM:
                continue
            try:
                rec = btx.build_one(p, 400, 42, out_root, work, v)
            except Exception as e:  # one pair must not stop the selection
                rec = {"pair": p, "ok": False, "reason": f"error: {type(e).__name__}: {e}"[:200]}
            tried.append(rec)
            print(f"[{op}] {p}: {'OK' if rec['ok'] else 'DROP ' + rec.get('reason', '')}", flush=True)
            if rec["ok"]:
                per[prob] += 1
                chosen.append((op, p))
                k += 1
        if k < N_PER_OP:
            print(f"[{op}] hanya {k} pasangan sah (kurang {N_PER_OP - k})", flush=True)
    manifest = {"lines": 400, "seed": 42, "tb_seed": btx.TB_SEED, "injected": "data/injected_o", "pairs": tried,
                "kept": sum(r["ok"] for r in tried), "dropped": sum(not r["ok"] for r in tried)}
    (out_root / "manifest.json").write_text(json.dumps(manifest, indent=2), encoding="utf-8", newline="\n")
    return chosen, {r["pair"]: r for r in tried if r["ok"]}


def main() -> None:
    inti, stats, x150, x400 = select_inti()
    lines = [f"# F6 Inti: {len(inti)} pasangan heldout (S, X150_heldout, X400_heldout), seed {SEED_INTI}, maks {PER_PROBLEM}/soal",
             f"# {json.dumps(stats)}"] + inti
    (ROOT / "eval" / "f6_inti_pairs.txt").write_text("\n".join(lines) + "\n", encoding="utf-8", newline="\n")
    print("\n".join(lines[:2]))

    o, ox400 = select_o()
    per_op = Counter(op for op, _ in o)
    lines = [f"# F6 Tier O: {len(o)} pasangan (OS, OX400), seed {SEED_O}, {N_PER_OP}/operator, maks {PER_PROBLEM}/soal",
             f"# per operator: {json.dumps(dict(per_op))}"] + [f"{p}  # {op}" for op, p in o]
    (ROOT / "eval" / "f6_o_pairs.txt").write_text("\n".join(lines) + "\n", encoding="utf-8", newline="\n")
    print("\n".join(lines[:2]))

    # Build files on disk must match the ones recorded in the manifest (the folder is gitignored).
    for tier, man in (("X150_heldout", x150), ("X400_heldout", x400), ("OX400", ox400)):
        for p in (inti if tier != "OX400" else [p for _o, p in o]):
            for name, h in man[p]["sha256"].items():
                assert sha(ROOT / "data" / "stitched" / tier / p / name) == h, (tier, p, name)

    hashes = {
        "S": {p: sha(ROOT / "data" / "injected" / f"{p}.json") for p in inti},
        "X150_heldout": {p: x150[p]["sha256"] for p in inti},
        "X400_heldout": {p: x400[p]["sha256"] for p in inti},
        "OS": {p: sha(ROOT / "data" / "injected_o" / f"{p}.json") for _op, p in o},
        "OX400": {p: ox400[p]["sha256"] for _op, p in o},
        "manifests": {n: sha(ROOT / "data" / "stitched" / n / "manifest.json") for n in ("X150_heldout", "X400_heldout", "OX400")}
        | {"injected_o": sha(ROOT / "data" / "injected_o" / "manifest.json")},
    }
    (ROOT / "eval" / "f6_benchmark_sha256.json").write_text(json.dumps(hashes, indent=2), encoding="utf-8", newline="\n")


if __name__ == "__main__":
    main()
