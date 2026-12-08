"""Agent B v3: prompt and model client for F1 (Blueprint v3 §4.3, §6.1).

Conditions:
- K1 `no-loc` : the whole module may be edited.
- K4 `oracle` : only the fragment (assign/always) containing the bug line may be edited.
- K0 `regen`  : the model writes the module from the spec alone, without seeing the broken code.

K1 and K4 use the SAME prompt (spec, numbered listing of the whole module,
simulator feedback, rejected attempts). The only difference is one location
sentence and the lines that may be edited, so the prompt length is practically
the same in both conditions.

What may not enter the prompt (enforced by `tests/test_v3_no_leak.py`): correct
code, RefModule, operator name, bug description, bug line number (except the
fragment range in K4), and the contents of `meta.json`.

Every model reply is stored in `<results>/fix_<key>.json`, including rejected
ones, so a run can be replayed exactly from the cache.
"""

from __future__ import annotations

import json
import time
from dataclasses import dataclass, field
from pathlib import Path
from typing import List, Optional, Sequence

from src.agent_b_fixer import Fixer, ModelTimeout, parse_code
from src.edit_format import MAX_CHANGED_LINES

CONDITIONS = ("K0", "K1", "K3", "K3v2", "K4")

EDIT_SYSTEM = (
    "You are an expert Verilog repair engineer. The module TopModule below fails its testbench. "
    "Find the bug and fix it with the smallest possible edit.\n"
    "Reply ONLY with one or more edit blocks in exactly this format, and nothing else:\n"
    "EDIT <first line>-<last line>\n"
    "OLD:\n"
    "<the current text of those lines, copied exactly>\n"
    "NEW:\n"
    "<the replacement lines>\n"
    "END\n"
    "Rules: (1) line numbers refer to the numbered listing; "
    "(2) OLD must be an exact copy of those lines, without the line numbers; "
    f"(3) at most {MAX_CHANGED_LINES} lines may change in total, and NEW may have more or fewer lines than OLD; "
    "(4) keep the module name and ports unchanged; "
    "(5) {location}"
)

LOCATION = {
    "K1": "the bug may be on any line of the module, and you may edit any line.",
    "K4": "the bug is inside lines {lo}-{hi}, and you may edit only lines {lo}-{hi}.",
}

REGEN_SYSTEM = (
    "You are an expert Verilog designer. Write the module TopModule described by the specification. "
    "Keep the module name and the port names exactly as specified. "
    "Output the complete module inside one ```verilog code block, nothing else."
)


def numbered(code: str) -> str:
    return "\n".join(f"{i:4d} | {l}" for i, l in enumerate(code.rstrip("\n").split("\n"), 1))


def k3_location(ranges: Optional[Sequence[Sequence[int]]]) -> str:
    """Location sentence for K3 (Agent A v3). `None` = last ladder step, whole module.

    "most likely": the Agent A location is not certain, unlike K4 (oracle).
    """
    if ranges is None:
        return LOCATION["K1"]
    rs = [f"{lo}-{hi}" for lo, hi in ranges]
    if len(rs) == 1:
        return f"the bug is most likely inside lines {rs[0]}, and you may edit only lines {rs[0]}."
    return f"the bug is most likely inside one of these line ranges: {', '.join(rs)}; you may edit only lines in these ranges."


def build_edit_messages(cond: str, spec: str, code: str, fragment: Optional[Sequence[int]] = None,
                        trace: Optional[List[str]] = None, history: Optional[List[str]] = None,
                        ranges: Optional[Sequence[Sequence[int]]] = None) -> List[dict]:
    if cond == "K4":
        lo, hi = fragment
        location = LOCATION["K4"].format(lo=lo, hi=hi)
    elif cond == "K1":
        location = LOCATION["K1"]
    elif cond == "K3":
        location = k3_location(ranges)
    else:
        raise ValueError(f"edit messages are for K1/K3/K4, not {cond}")
    parts = ["## Specification", spec.strip(), "", "## Current code of TopModule (numbered listing)", numbered(code)]
    if trace:
        parts += ["", "## Simulator feedback (testbench result of the current code)", "\n".join(trace[:10])]
    if history:
        parts += ["", "## Previous attempts on this code that did NOT fix the bug (do not repeat them)"]
        parts += [f"{k}. {h}" for k, h in enumerate(history, 1)]
    parts += ["", "Reply only with EDIT blocks."]
    return [{"role": "system", "content": EDIT_SYSTEM.replace("{location}", location)},
            {"role": "user", "content": "\n".join(parts)}]


def build_regen_messages(spec: str, previous: Optional[str] = None, trace: Optional[List[str]] = None,
                         history: Optional[List[str]] = None) -> List[dict]:
    parts = ["## Specification", spec.strip()]
    if previous is not None:
        parts += ["", "## Your best previous attempt (it does NOT pass the testbench yet)", "```verilog", previous.rstrip(), "```"]
    if trace:
        parts += ["", "## Simulator feedback for that attempt", "\n".join(trace[:10])]
    if history:
        parts += ["", "## Other attempts that were worse (do not repeat them)"]
        parts += [f"{k}. {h}" for k, h in enumerate(history, 1)]
    parts += ["", "Return the complete module in one ```verilog block."]
    return [{"role": "system", "content": REGEN_SYSTEM}, {"role": "user", "content": "\n".join(parts)}]


@dataclass
class Reply:
    text: Optional[str]
    cached: bool
    key: str
    seconds: float = 0.0
    usage: Optional[dict] = None
    error: Optional[str] = None
    infra_error: bool = False
    timed_out: bool = False
    meta: dict = field(default_factory=dict)


class ModelClient:
    """One model call = one reply, stored whatever it contains."""

    def __init__(self, results_dir: str, fixer: Optional[Fixer] = None, offline: bool = False):
        """`offline=True`: pure replay. A reply missing from the cache -> service failure
        (no model call), so an incomplete replay shows up as LIMIT."""
        self.offline = offline
        self.results_dir = Path(results_dir)
        self.results_dir.mkdir(parents=True, exist_ok=True)
        self.fixer = fixer or Fixer(results_dir=str(self.results_dir), backend="http")
        if self.fixer.backend != "http":
            raise ValueError("Agent B v3 only uses the http backend (Blueprint v3 §4.3)")

    def ask(self, messages: List[dict]) -> Reply:
        f = self.fixer
        key = "v3_" + f._cache_key(messages)
        path = self.results_dir / f"fix_{key}.json"
        if path.exists():
            rec = json.loads(path.read_text(encoding="utf-8"))
            return Reply(rec["response"], True, key, rec.get("seconds", 0.0), rec.get("usage"))
        if self.offline:
            return Reply(None, False, key, 0.0, error="offline replay: reply not in cache", infra_error=True)
        t0 = time.time()
        try:
            text = f._call_api(messages)
        except Exception as e:  # service failure: not stored, may be retried
            return Reply(None, False, key, round(time.time() - t0, 1), error=str(e), infra_error=True, timed_out=isinstance(e, ModelTimeout))
        secs = round(time.time() - t0, 1)
        rec = {
            "key": key, "backend": f.backend, "model": f.model, "temperature": f.temperature,
            "timestamp": time.strftime("%Y-%m-%dT%H:%M:%S"), "seconds": secs, "messages": messages,
            "prompt_chars": sum(len(m["content"]) for m in messages), "response": text,
            "usage": f._last_usage, **f._last_meta,
        }
        path.write_text(json.dumps(rec, ensure_ascii=False, indent=2), encoding="utf-8")
        return Reply(text, False, key, secs, f._last_usage, meta=dict(f._last_meta))


def regen_candidate(text: str) -> Optional[str]:
    code = parse_code(text or "")
    return code if code and "module TopModule" in code else None
