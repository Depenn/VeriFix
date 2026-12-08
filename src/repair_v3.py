"""v3 repair loop for F1 (Blueprint v3 §4.4, §6.2).

Per pair x condition:
  Agent C baseline -> feedback
  repeat until PASS or the budget runs out:
      Agent B (K0/K1/K4) -> reply
      K1/K4: apply EDIT blocks (guard v2); K0: take the whole module
      Agent C -> score; better -> accept, otherwise -> rollback + add to history

Counting rules (written before the F1 run):
- Budget = `max_calls` model replies per pair x condition. Cached replies count
  too, so a replay matches the original run exactly.
- Service failures (HTTP error, empty reply) do NOT use the budget; 3 in a row
  -> `LIMIT api_unavailable` (may be resumed).
- A 300 s timeout also does not use the budget; `max_timeouts` of them -> `LIMIT
  timeout`, reported separately from FAIL.
- Unusable replies (wrong format, edit outside the allowed lines, too large) use
  the budget and enter history: that is a model failure.
- No per-pair wall-clock limit other than the per-call limit (DGX speed
  differences are not a property of the condition).
- Testbench and reference hashes are checked before, after every call, and at the end.
"""

from __future__ import annotations

import difflib
import hashlib
import json
import time
from dataclasses import asdict, dataclass, field
from pathlib import Path
from typing import Callable, List, Optional, Sequence

from src.agent_b_v3 import ModelClient, build_edit_messages, build_regen_messages, regen_candidate
from src.agent_c_validator import Validator
from src.edit_format import apply_edits, parse_edits
from src.orchestrator import describe_attempt, score_result

MAX_INFRA_STREAK = 3

# K3: ladder by the number of replies already used (rules in
# Documentation/F3/Plan.md): reply 1-2 first fragment, 3 top three,
# 4 whole cone, 5 whole module.
K3_STAGE_BY_CALLS = (1, 1, 2, 3, 4)

# K3v2 (F4, rules in Documentation/F4/Plan.md, written before the run): v1 ladder +
#  (a) an edit outside the region whose lines all fall in a candidate fragment (cone
#      of a failing output) -> that fragment is added to the region and the SAME
#      reply is applied again (without a new call);
#  (b) a reply whose hunks are exactly the same as an attempt already rejected on
#      the same best code -> the rest of the schedule moves up one ladder step
#      (offset +1).
# Budget and counting are the same as K3. The prompt is built exactly like K3.
K3_CONDS = ("K3", "K3v2")


def merge_ranges(ranges):
    out: List[List[int]] = []
    for lo, hi in sorted([int(a), int(b)] for a, b in ranges):
        if out and lo <= out[-1][1] + 1:
            out[-1][1] = max(out[-1][1], hi)
        else:
            out.append([lo, hi])
    return out


def reply_signature(text: Optional[str]):
    """Normalized hunk; None if there is no EDIT block (not considered a 'repeat')."""
    hs = parse_edits(text or "")
    if not hs:
        return None
    n = lambda xs: tuple(" ".join(x.split()) for x in xs)  # noqa: E731
    return tuple(sorted((h.first, h.last, n(h.old), n(h.new)) for h in hs))


def expand_to_cone(ranked, hunks, allowed) -> Optional[List[List[int]]]:
    """Candidate fragments that cover ALL hunk lines outside `allowed`, or None."""
    out_lines = {ln for h in hunks for ln in range(h.first, h.last + 1) if ln not in allowed}
    if not out_lines:
        return None
    add = [f for f in ranked if f.candidate and any(f.first <= ln <= f.last for ln in out_lines)]
    covered = {ln for f in add for ln in range(f.first, f.last + 1)}
    if not out_lines <= covered:
        return None
    return merge_ranges([f.first, f.last] for f in add)


def k3_regions(ranked, stage: int):
    """Range [lo, hi] editable at ladder step `stage`; None = the whole module."""
    if stage >= 4:
        return None
    if stage == 1:
        chosen = ranked[:1]
    elif stage == 2:
        chosen = ranked[:3]
    else:
        chosen = [f for f in ranked if f.candidate] or ranked
    return sorted([f.first, f.last] for f in chosen)


def _log_text(vr) -> str:
    try:
        return Path(vr.sim_log).read_text(encoding="utf-8", errors="ignore") if vr.sim_log else ""
    except OSError:
        return ""


@dataclass
class Step:
    iter: int
    cached: bool = False
    seconds: float = 0.0
    usage: Optional[dict] = None
    error: Optional[str] = None
    infra_error: bool = False
    timed_out: bool = False
    edit_error: Optional[str] = None
    status: Optional[str] = None
    mismatches: Optional[int] = None
    accepted: bool = False
    changed_lines: List[int] = field(default_factory=list)
    reply_key: str = ""
    stage: Optional[int] = None  # K3: ladder step (1 first fragment, 2 top three, 3 cone, 4 module)
    ranges: Optional[List[List[int]]] = None  # K3: editable line ranges
    top1_ties: Optional[int] = None  # K3: number of tied fragments at rank 1
    expanded: Optional[List[List[int]]] = None  # K3v2 (a): ranges added to the region
    repeat: bool = False  # K3v2 (b): reply repeats an already rejected attempt


def _sha(p: str) -> str:
    return hashlib.sha256(Path(p).read_bytes()).hexdigest()


def original_lines_changed(original: str, candidate: str) -> List[int]:
    """Line numbers in `original` that changed/were deleted, or where a new line is inserted."""
    a, b = original.split("\n"), candidate.split("\n")
    out = set()
    for tag, i1, i2, _j1, _j2 in difflib.SequenceMatcher(a=a, b=b, autojunk=False).get_opcodes():
        if tag == "equal":
            continue
        out.update(range(i1 + 1, i2 + 1) if i2 > i1 else [max(1, i1)])
    return sorted(out)


def run_v3(client: ModelClient, cond: str, buggy: str, spec: str, tb_path: str, ref_path: str,
           work_dir: str, key: str, fragment: Optional[Sequence[int]] = None,
           bug_lines: Sequence[int] = (), max_calls: int = 5, max_timeouts: int = 3,
           validator: Optional[Validator] = None,
           localizer: Optional[Callable[[str, str], list]] = None) -> dict:
    """`localizer(code, sim_log)` -> ranked fragments (K3 only, Agent A v3)."""
    if cond in K3_CONDS and localizer is None:
        raise ValueError("K3 needs a localizer")
    work = Path(work_dir) / key
    work.mkdir(parents=True, exist_ok=True)
    v = validator or Validator(workdir=work / "_validator")
    hashes = {p: _sha(p) for p in (tb_path, ref_path)}

    def tampered() -> List[str]:
        return [p for p, h in hashes.items() if _sha(p) != h]

    t0 = time.time()
    steps: List[Step] = []
    base = work / "baseline.sv"
    base.write_text(buggy, encoding="utf-8", newline="\n")
    vb = v.validate(str(base), tb_path, ref_v_path=ref_path)
    best_text, best_score, trace = buggy, score_result(vb), vb.trace_lines[:10]
    best_log = _log_text(vb)  # K3: full log of the best code (Agent A input)
    ranked = localizer(best_text, best_log) if cond in K3_CONDS else None
    offset = 0  # K3v2 (b)
    extra: List[List[int]] = []  # K3v2 (a): extra region, dropped on relocalization
    rejected_sigs: set = set()  # K3v2 (b): attempts rejected on the current best code

    def note_rejected(st: "Step", sig) -> None:
        nonlocal offset
        if sig is None:
            return
        if sig in rejected_sigs:
            st.repeat = True
            offset += 1
        rejected_sigs.add(sig)
    if cond == "K0":
        # K0 never sees the broken code, so its first candidate (even a compile
        # failure) must become "its own best module" and the error must become
        # feedback. Before the evening of 25 Nov, the initial score was the broken
        # code's score, so a module that failed to compile was never accepted and
        # the model retried without seeing the error (8/8 K0 failures in the first
        # F1 run).
        best_score = (3, 0, 0)
    best_regen: Optional[str] = None  # K0: the model's own best candidate
    history: List[str] = []
    calls = infra = timeouts = streak = 0
    status, reason = "FAIL", "max_calls"
    tokens = {"prompt": 0, "completion": 0}

    if vb.status == "PASS":
        status, reason = "PASS", "baseline already passes"

    it = 0
    while status != "PASS" and calls < max_calls:
        it += 1
        stage = regions = None
        if cond == "K0":
            msgs = build_regen_messages(spec, best_regen, trace if best_regen is not None else None, history)
        elif cond in K3_CONDS:
            stage = K3_STAGE_BY_CALLS[min(calls, len(K3_STAGE_BY_CALLS) - 1)]
            if cond == "K3v2":
                stage = min(4, stage + offset)
            regions = k3_regions(ranked, stage)
            if cond == "K3v2" and regions is not None and extra:
                regions = merge_ranges(regions + extra)
            msgs = build_edit_messages("K3", spec, best_text, None, trace, history, ranges=regions)
        else:
            msgs = build_edit_messages(cond, spec, best_text, fragment, trace, history)
        r = client.ask(msgs)
        st = Step(iter=it, cached=r.cached, seconds=r.seconds, usage=r.usage, error=r.error,
                  infra_error=r.infra_error, timed_out=r.timed_out, reply_key=r.key,
                  stage=stage, ranges=regions)
        if cond in K3_CONDS:
            top = ranked[0]
            st.top1_ties = sum(1 for f in ranked if f.candidate == top.candidate and round(f.score, 9) == round(top.score, 9))
        if tampered():
            steps.append(st)
            status, reason = "TAMPERED", ",".join(tampered())
            break
        if r.infra_error:
            steps.append(st)
            if r.timed_out:
                timeouts += 1
                if timeouts >= max_timeouts:
                    status, reason = "LIMIT", "timeout"
                    break
            else:
                infra += 1
                streak += 1
                if streak >= MAX_INFRA_STREAK:
                    status, reason = "LIMIT", "api_unavailable"
                    break
            continue
        streak = 0
        calls += 1
        if r.usage:
            tokens["prompt"] += r.usage.get("prompt_tokens") or 0
            tokens["completion"] += r.usage.get("completion_tokens") or 0

        if cond == "K0":
            cand = regen_candidate(r.text)
            if cand is None:
                st.edit_error = "no complete TopModule in a ```verilog block"
        else:
            if cond == "K4":
                allowed = range(fragment[0], fragment[1] + 1)
            elif cond in K3_CONDS and regions is not None:
                allowed = sorted({ln for lo, hi in regions for ln in range(lo, hi + 1)})
            else:
                allowed = range(1, len(best_text.split("\n")) + 1)
            er = apply_edits(best_text, r.text, allowed)
            if cond == "K3v2" and regions is not None and er.candidate is None and er.hunks:
                add = expand_to_cone(ranked, er.hunks, set(allowed))
                if add:
                    st.expanded = add
                    extra = merge_ranges(extra + add)
                    er = apply_edits(best_text, r.text, set(allowed) | {ln for lo, hi in add for ln in range(lo, hi + 1)})
            cand, st.edit_error = er.candidate, er.error
        sig = reply_signature(r.text) if cond == "K3v2" else None
        if cand is None:
            history.append(f"Rejected before simulation: {st.edit_error}")
            note_rejected(st, sig)
            steps.append(st)
            continue

        cpath = work / f"{cond}_iter{it:02d}.sv"
        cpath.write_text(cand, encoding="utf-8", newline="\n")
        vc = v.validate(str(cpath), tb_path, ref_v_path=ref_path)
        st.status, st.mismatches = vc.status, vc.mismatches
        st.changed_lines = original_lines_changed(buggy, cand) if cond != "K0" else []
        sc = score_result(vc)
        if sc < best_score:
            st.accepted = True
            best_score, trace, history = sc, vc.trace_lines[:10], []
            rejected_sigs.clear()
            if cond == "K0":
                best_regen = cand
            else:
                best_text = cand
            if cond in K3_CONDS and vc.status != "PASS":
                best_log = _log_text(vc)  # code changed -> Agent A is recomputed
                ranked = localizer(best_text, best_log)
                extra = []
            if vc.status == "PASS":
                status, reason = "PASS", "ok"
        else:
            before = best_regen if cond == "K0" else best_text
            history.append(describe_attempt(before or "", cand, vc) if before is not None else f"attempt -> {vc.status}, {vc.mismatches} mismatches")
            note_rejected(st, sig)
        steps.append(st)

    if status not in ("TAMPERED",) and tampered():
        status, reason = "TAMPERED", ",".join(tampered())

    final = best_regen if cond == "K0" else best_text
    changed = original_lines_changed(buggy, final) if (cond != "K0" and final is not None) else []
    pass_iter = next((s.iter for s in steps if s.status == "PASS"), None)
    rec = {
        "key": key, "condition": cond, "status": status, "reason": reason, "passed": status == "PASS",
        "calls": calls, "iterations": it, "infra_errors": infra, "timeouts": timeouts,
        "pass_iter": pass_iter,
        "pass_stage": next((s.stage for s in steps if s.status == "PASS"), None),
        "pass_first_call": pass_iter is not None and sum(1 for s in steps if not s.infra_error and s.iter <= pass_iter) == 1,
        "changed_lines": changed,
        "touched_bug": bool(set(changed) & set(bug_lines)) if cond != "K0" else None,
        "baseline_mismatches": vb.mismatches, "tokens": tokens,
        "seconds": round(time.time() - t0, 1), "fragment": list(fragment) if fragment else None,
        "steps": [asdict(s) for s in steps],
    }
    if final is not None:
        (work / f"{cond}_best.sv").write_text(final, encoding="utf-8", newline="\n")
    (work / f"{cond}_record.json").write_text(json.dumps(rec, indent=2), encoding="utf-8")
    return rec
