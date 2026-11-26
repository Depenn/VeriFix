"""F1 "eksperimen nol" (Blueprint v3 §7): K0/K1/K4 x {S, X400} x pasangan dev.

Aturan (ditulis sebelum run, lihat juga `src/repair_v3.py`):
- Model: `FIXER_MODEL` di Ollama DGX lewat tunnel, digest dicek sebelum batch
  (`--digest`, bawaan `aaee06c39dcf`); beda -> batch berhenti.
- K0 `regen` hanya di Tier S (menulis ulang modul 400 baris tidak muat di batas
  300 s per panggilan di DGX, FACTS §6d).
- Urutan: per pasangan, semua kondisi dijalankan berurutan (S dulu, lalu X400),
  supaya perubahan beban DGX terbagi rata ke semua kondisi.
- Hasil: `<out>/summary.csv` + rekaman per pasangan; cache jawaban di
  `<out>/<tier>_<cond>/fix_*.json`.
- `--resume`: baris yang sudah final dilewati; `LIMIT api_unavailable`/`timeout` diulang.

Contoh (tunnel ke DGX sudah dibuka):
  $env:FIXER_BACKEND="http"; $env:ZEN_BASE_URL="http://localhost:11435/v1"; $env:FIXER_MODEL="qwen3.8:latest"
  $env:FIXER_API_KEY="ollama"; $env:FIXER_REASONING_EFFORT="none"; $env:FIXER_SEED="42"
  python scripts/run_f1.py --pairs-file eval/f1_pairs.txt --out results/v3/f1
"""

from __future__ import annotations

import argparse
import csv
import json
import os
import sys
import urllib.request
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT))

from src.agent_a_v3 import localize_v3  # noqa: E402
from src.agent_b_v3 import ModelClient  # noqa: E402
from src.official_run import check_official_backend  # noqa: E402
from src.repair_v3 import run_v3  # noqa: E402
from src.spec import load_spec  # noqa: E402
from tools.stitch import parse_module  # noqa: E402

FREEZE = ROOT / "eval" / "agent_a_v3_freeze.json"
FIELDS = ["tier", "condition", "pair", "operator", "status", "reason", "passed", "pass_first_call", "pass_stage", "touched_bug",
          "calls", "iterations", "infra_errors", "timeouts", "changed_lines", "bug_lines", "fragment",
          "prompt_tokens", "completion_tokens", "seconds"]


def check_digest(expected: str) -> str:
    base = os.environ.get("ZEN_BASE_URL", "").rstrip("/")
    model = os.environ.get("FIXER_MODEL", "")
    root = base[:-3] if base.endswith("/v1") else base
    with urllib.request.urlopen(root + "/api/tags", timeout=30) as r:
        tags = json.load(r)
    found = next((m for m in tags.get("models", []) if m.get("name") == model), None)
    if not found or not found.get("digest", "").startswith(expected):
        raise SystemExit(f"model digest check failed: {model} -> {found and found.get('digest')} (expected {expected})")
    return found["digest"]


def load_case(tier: str, pair: str) -> dict:
    """Tier: `S`, `X400`, `X400_tune`, `X150_heldout`, `X400_heldout` (pasangan lama) atau
    `OS`, `OX400` (Tier O, pasangan dari `data/injected_o`, F5)."""
    if tier == "R":  # Tier R (CirFix, F5): data/tier_r/<skenario>/, tanpa berkas injected
        pdir = ROOT / "data" / "tier_r" / pair
        meta = json.loads((pdir / "meta.json").read_text(encoding="utf-8"))
        buggy = (pdir / "buggy.sv").read_text(encoding="utf-8")
        m = parse_module(buggy)
        c = next((c for c in m.chunks if c.first <= meta["bug_lines"][0] <= c.last), None)
        return {
            "buggy": buggy, "spec": (pdir / "spec.txt").read_text(encoding="utf-8"), "operator": "cirfix_" + meta["project"],
            "tb": str(pdir / "tb.sv"), "ref": str(pdir / "ref.sv"),
            "fragment": (c.first, c.last) if c else (1, len(buggy.split("\n"))), "bug_lines": meta["bug_lines"],
        }
    injected = ROOT / "data" / ("injected_o" if tier.startswith("O") else "injected")
    d = json.loads((injected / f"{pair}.json").read_text(encoding="utf-8"))
    if tier in ("S", "OS"):
        m = parse_module(d["buggy"])
        c = next(c for c in m.chunks if c.first <= d["bug_line"] <= c.last)
        return {
            "buggy": d["buggy"], "spec": load_spec(d["problem"]), "operator": d["operator"],
            "tb": str(ROOT / "Dataset" / "patched" / f"{d['problem']}_test.sv"),
            "ref": str(ROOT / "Dataset" / "patched" / f"{d['problem']}_ref.sv"),
            "fragment": (c.first, c.last), "bug_lines": [d["bug_line"]],
        }
    pdir = ROOT / "data" / "stitched" / tier / pair
    meta = json.loads((pdir / "meta.json").read_text(encoding="utf-8"))
    return {
        "buggy": (pdir / "buggy.sv").read_text(encoding="utf-8"), "spec": (pdir / "spec.txt").read_text(encoding="utf-8"),
        "operator": d["operator"], "tb": str(pdir / "tb.sv"), "ref": str(pdir / "ref.sv"),
        "fragment": tuple(meta["fragment"]), "bug_lines": meta["bug_lines"],
    }


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument("--pairs-file", required=True)
    ap.add_argument("--out", default="results/v3/f1")
    ap.add_argument("--tiers", default="S,X400")
    ap.add_argument("--conditions", default="K0,K1,K4")
    ap.add_argument("--max-calls", type=int, default=5)
    ap.add_argument("--digest", default="aaee06c39dcf")
    ap.add_argument("--resume", action="store_true")
    ap.add_argument("--offline", action="store_true",
                    help="replay: hanya cache, tidak ada panggilan model (cache kosong -> LIMIT api_unavailable)")
    args = ap.parse_args()

    out = ROOT / args.out if not Path(args.out).is_absolute() else Path(args.out)
    check_official_backend(out)
    digest = "offline-replay" if args.offline else check_digest(args.digest)
    out.mkdir(parents=True, exist_ok=True)
    (out / "run_config.json").write_text(json.dumps({
        "model": os.environ.get("FIXER_MODEL"), "digest": digest, "base_url": os.environ.get("ZEN_BASE_URL"),
        "reasoning_effort": os.environ.get("FIXER_REASONING_EFFORT"), "seed": os.environ.get("FIXER_SEED"),
        "max_calls": args.max_calls, "tiers": args.tiers, "conditions": args.conditions, "pairs_file": args.pairs_file, "offline": args.offline,
    }, indent=2), encoding="utf-8")

    pairs = [l.split("#")[0].strip() for l in (ROOT / args.pairs_file).read_text(encoding="utf-8").splitlines()]
    pairs = [p for p in pairs if p]
    csv_path = out / "summary.csv"
    rows = []
    if args.resume and csv_path.exists():
        with csv_path.open(encoding="utf-8", newline="") as f:
            rows = [r for r in csv.DictReader(f) if r["reason"] not in ("api_unavailable", "timeout")]
    done = {(r["tier"], r["condition"], r["pair"]) for r in rows}

    def save():
        with csv_path.open("w", encoding="utf-8", newline="") as f:
            w = csv.DictWriter(f, fieldnames=FIELDS)
            w.writeheader()
            w.writerows(rows)

    localizer = None
    if {"K3", "K3v2"} & set(args.conditions.split(",")):
        # Agent A v3 yang dibekukan (F3): bobot dari berkas pembekuan, tidak boleh diubah di sini.
        weights = json.loads(FREEZE.read_text(encoding="utf-8"))["weights"]
        localizer = lambda code, log: localize_v3(code, log, weights)  # noqa: E731
    clients = {}
    for pair in pairs:
        for tier in args.tiers.split(","):
            case = load_case(tier, pair)
            for cond in args.conditions.split(","):
                if cond == "K0" and tier != "S":
                    continue
                if (tier, cond, pair) in done:
                    continue
                cdir = out / f"{tier}_{cond}"
                cdir.mkdir(parents=True, exist_ok=True)
                # K3v2 memakai cache K3: prompt yang sama -> jawaban yang sama, DGX tidak dipanggil dua kali.
                cache_cond = "K3" if cond == "K3v2" else cond
                client = clients.setdefault((tier, cache_cond), ModelClient(str(out / f"{tier}_{cache_cond}"), offline=args.offline))
                rec = run_v3(client, cond, case["buggy"], case["spec"], case["tb"], case["ref"],
                             work_dir=str(out / "work" / f"{tier}_{cond}"), key=pair,
                             fragment=case["fragment"], bug_lines=case["bug_lines"], max_calls=args.max_calls,
                             localizer=localizer if cond in ("K3", "K3v2") else None)
                (cdir / f"run_{pair}.json").write_text(json.dumps(rec, indent=2), encoding="utf-8")
                rows.append({
                    "tier": tier, "condition": cond, "pair": pair, "operator": case["operator"],
                    "status": rec["status"], "reason": rec["reason"], "passed": rec["passed"],
                    "pass_first_call": rec["pass_first_call"], "pass_stage": rec.get("pass_stage"), "touched_bug": rec["touched_bug"],
                    "calls": rec["calls"], "iterations": rec["iterations"], "infra_errors": rec["infra_errors"],
                    "timeouts": rec["timeouts"], "changed_lines": " ".join(map(str, rec["changed_lines"])),
                    "bug_lines": " ".join(map(str, case["bug_lines"])), "fragment": "-".join(map(str, case["fragment"])),
                    "prompt_tokens": rec["tokens"]["prompt"], "completion_tokens": rec["tokens"]["completion"],
                    "seconds": rec["seconds"],
                })
                save()
                print(f"[{tier} {cond}] {pair}: {rec['status']} ({rec['reason']}) calls={rec['calls']} "
                      f"touched={rec['touched_bug']} {rec['seconds']}s tok={rec['tokens']}", flush=True)
                if rec["reason"] == "api_unavailable":
                    raise SystemExit(3)


if __name__ == "__main__":
    main()
