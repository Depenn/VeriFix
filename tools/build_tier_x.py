"""Build Tier X pairs and run the 4 mandatory checks (Blueprint v3 §5.2).

For each target pair:
  1. pick fillers (reference modules of other problems) until the code line count approaches the target;
  2. stitch `TopModule` (buggy) and `RefModule` (correct) with `tools/stitch.py`;
  3. generate a differential testbench (`tools/gen_diff_tb.py`) and a combined spec;
  4. checks:
     (i)   correct vs correct 0 mismatches over 3 seeds;
     (ii)  buggy vs correct fails;
     (iii) bug line replaced with the correct version -> 0 mismatches;
     (iv)  mismatching outputs are only the target output or outputs that depend on it.
  A pair that fails any check is dropped and recorded (not patched).

Output per pair under `data/stitched/X<len>/<pair>/`:
  buggy.sv, spec.txt     -> may be put in the prompt
  ref.sv, meta.json      -> ANSWER KEY, must not be put in the prompt (except
                            `fragment` for the K4 `oracle` condition)
  tb.sv                  -> testbench (Agent C feedback)
Summary: `data/stitched/X<len>/manifest.json` (including the SHA-256 of each file).

Example:
  python tools/build_tier_x.py --lines 400 --pairs-file eval/f1_pairs.txt --seed 42
"""

from __future__ import annotations

import argparse
import hashlib
import json
import re
import shutil
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT))

from src.agent_c_validator import Validator  # noqa: E402
from src.spec import load_spec  # noqa: E402
from tools.gen_diff_tb import gen_tb  # noqa: E402
from tools.stitch import _INTRO, StitchError, build_spec, parse_module, stitch  # noqa: E402

DEV_MAX = 127  # Prob001-127 = split dev (FACTS §5)
CHECK_SEEDS = (1001, 1002, 1003)
TB_SEED = 42  # feedback testbench seed; the final judge (F2) uses a different seed
INJECTED = ROOT / "data" / "injected"  # Tier O: --injected data/injected_o


def module_lines(m) -> int:
    """Estimated number of non-blank code lines that one sub-module contributes to TopModule:
    body contents + one header line per port (clk is shared)."""
    body = sum(1 for c in m.chunks for l in m.chunk_text(c) if l.strip())
    return body + sum(1 for p in m.ports if p.name != "clk")


def problem_no(problem: str) -> int:
    return int(re.match(r"Prob(\d+)", problem).group(1))


def eligible_fillers(exclude: set) -> list:
    """Dev references that can be stitched and whose spec is in the standard format."""
    out = []
    for p in sorted((ROOT / "Dataset" / "patched").glob("Prob*_ref.sv")):
        prob = p.name[:-len("_ref.sv")]
        if problem_no(prob) > DEV_MAX or prob in exclude:
            continue
        try:
            spec = load_spec(prob)
        except FileNotFoundError:
            continue
        if not _INTRO.search(spec):
            continue  # "debug" problems whose spec contains code
        text = p.read_text(encoding="utf-8")
        try:
            m = parse_module(text)
        except StitchError:
            continue
        out.append((prob, text, module_lines(m)))
    return out


def sha(path: Path) -> str:
    return hashlib.sha256(path.read_bytes()).hexdigest()


def simulate(v: Validator, work: Path, dut_text: str, ref_text: str, tb_text: str, tag: str):
    d = work / tag
    if d.exists():
        shutil.rmtree(d)
    d.mkdir(parents=True)
    (d / "dut.sv").write_text(dut_text, encoding="utf-8", newline="\n")
    (d / "ref.sv").write_text(ref_text, encoding="utf-8", newline="\n")
    (d / "tb.sv").write_text(tb_text, encoding="utf-8", newline="\n")
    r = v.validate(str(d / "dut.sv"), str(d / "tb.sv"), ref_v_path=str(d / "ref.sv"))
    hints = re.findall(r"Hint: Output '([^']+)' has \d+ mismatches", Path(r.sim_log).read_text(encoding="utf-8")) if r.sim_log else []
    return r, hints


def build_one(pair: str, target_lines: int, seed: int, out_root: Path, work: Path, v: Validator) -> dict:
    d = json.loads((INJECTED / f"{pair}.json").read_text(encoding="utf-8"))
    prob = d["problem"]
    rec = {"pair": pair, "problem": prob, "operator": d["operator"], "ok": False}
    if not _INTRO.search(load_spec(prob)):
        rec["reason"] = "target spec is not in standard format"
        return rec
    import random
    rng = random.Random(f"{seed}:{pair}")
    pool = eligible_fillers({prob})
    rng.shuffle(pool)
    total = module_lines(parse_module(d["buggy"])) + 5  # + lines for module/);/endmodule
    fillers = []
    for fp, ft, n in pool:
        if total >= target_lines:
            break
        if total + n > target_lines * 1.1:
            continue
        fillers.append((fp, ft))
        total += n
    try:
        st = stitch(d["buggy"], d["fixed"], d["bug_line"], prob, fillers, seed=rng.randrange(2**31))
    except StitchError as e:
        rec["reason"] = f"stitch: {e}"
        return rec
    rec.update(code_lines=st.code_lines, fillers=[f for f, _ in fillers], chains=len(st.chains))
    if abs(st.code_lines - target_lines) > 0.15 * target_lines:
        rec["reason"] = f"length {st.code_lines} too far from {target_lines}"
        return rec

    prompts = {s.problem: load_spec(s.problem) for s in st.subs}
    spec = build_spec(st, prompts, seed)
    tb = gen_tb(st, TB_SEED)
    ref_as_top = st.ref.replace("module RefModule", "module TopModule", 1)
    checks = {}

    ok_i = True
    for s in CHECK_SEEDS:
        r, _ = simulate(v, work, ref_as_top, st.ref, gen_tb(st, s), f"{pair}_i{s}")
        ok_i &= r.status == "PASS"
    checks["i_ref_vs_ref"] = ok_i

    r2, hints = simulate(v, work, st.top, st.ref, tb, f"{pair}_ii")
    checks["ii_buggy_fails"] = r2.status == "FAIL" and (r2.mismatches or 0) > 0
    rec["baseline_mismatches"] = r2.mismatches
    rec["failing_outputs"] = hints

    tl, rl = st.top.splitlines(), st.ref.splitlines()
    patched = "\n".join(rl[k] if (k + 1) in st.bug_lines else tl[k] for k in range(len(tl))) + "\n"
    r3, _ = simulate(v, work, patched, st.ref, tb, f"{pair}_iii")
    checks["iii_fix_passes"] = r3.status == "PASS"

    checks["iv_only_downstream"] = bool(hints) and set(hints) <= set(st.downstream_outputs)
    rec["checks"] = checks
    if not all(checks.values()):
        rec["reason"] = "failed " + ", ".join(k for k, ok in checks.items() if not ok)
        return rec

    pdir = out_root / pair
    pdir.mkdir(parents=True, exist_ok=True)
    files = {"buggy.sv": st.top, "ref.sv": st.ref, "tb.sv": tb, "spec.txt": spec}
    for name, text in files.items():
        (pdir / name).write_text(text, encoding="utf-8", newline="\n")
    meta = {
        "pair": pair, "problem": prob, "operator": d["operator"], "source_bug_line": d["bug_line"],
        "bug_lines": st.bug_lines, "fragment": list(st.fragment), "code_lines": st.code_lines,
        "total_lines": len(tl), "fillers": [f for f, _ in fillers],
        "chains": [{"producer": st.subs[a].problem, "output": b, "consumer": st.subs[c].problem, "input": e} for a, b, c, e in st.chains],
        "downstream_outputs": st.downstream_outputs, "failing_outputs": hints,
        "baseline_mismatches": r2.mismatches, "tb_seed": TB_SEED, "seed": seed,
    }
    (pdir / "meta.json").write_text(json.dumps(meta, indent=2), encoding="utf-8")
    rec["sha256"] = {n: sha(pdir / n) for n in [*files, "meta.json"]}
    rec["ok"] = True
    return rec


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument("--lines", type=int, default=400)
    ap.add_argument("--pairs-file", required=True)
    ap.add_argument("--seed", type=int, default=42)
    ap.add_argument("--out", default="")
    ap.add_argument("--injected", default="data/injected", help="Tier S pair folder (Tier O: data/injected_o)")
    args = ap.parse_args()
    global INJECTED
    INJECTED = ROOT / args.injected
    out_root = Path(args.out) if args.out else ROOT / "data" / "stitched" / f"X{args.lines}"
    out_root.mkdir(parents=True, exist_ok=True)
    work = ROOT / "work" / "stitch"
    v = Validator(workdir=work / "_validator")
    pairs = [l.split("#")[0].strip() for l in (ROOT / args.pairs_file).read_text(encoding="utf-8").splitlines()]
    pairs = [p for p in pairs if p]
    recs = []
    for p in pairs:
        try:
            rec = build_one(p, args.lines, args.seed, out_root, work, v)
        except Exception as e:  # one pair must not abort the batch
            rec = {"pair": p, "ok": False, "reason": f"error: {type(e).__name__}: {e}"[:200]}
        recs.append(rec)
        print(f"{p}: {'OK' if rec['ok'] else 'DROP ' + rec.get('reason', '')} lines={rec.get('code_lines')} chains={rec.get('chains')} fail_out={rec.get('failing_outputs')}", flush=True)
    manifest = {"lines": args.lines, "seed": args.seed, "tb_seed": TB_SEED, "injected": args.injected, "pairs": recs,
                "kept": sum(r["ok"] for r in recs), "dropped": sum(not r["ok"] for r in recs)}
    (out_root / "manifest.json").write_text(json.dumps(manifest, indent=2), encoding="utf-8")
    print(f"\nkept {manifest['kept']}/{len(recs)} -> {out_root / 'manifest.json'}")


if __name__ == "__main__":
    main()
