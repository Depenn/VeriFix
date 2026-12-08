"""Agent A - The Localizer.

Points at suspicious lines that may contain a bug, **without AI**. Rule based
on regex + `begin`/`end` block tracking (not AST, no pyverilog).

Output: a list of `Suspect` entries with line numbers, rule, and confidence
score. Sorted from the most suspicious down. The more specific a pattern is
(e.g. a duplicate case label), the higher its score, so that generic patterns
(e.g. "this is an assign line") do not flood the top of the ranking.

Score calibration follows the findings on the `data/injected/` dataset, 460-pair
version (Prob001-Prob127 = **dev** split):
  - `if (!...)`            -> 62/62 `if_negate` bugs
  - duplicate case label   -> 63/106 `case_value` bugs
  - truncated binary literal -> 12/12 `width_truncate` bugs

RULES FROZEN (2 Nov 2026). Prob128-Prob156 is the **heldout** split used to
measure accuracy honestly (`eval/localizer_eval.py`). Do not add/tune rules by
looking at heldout results; if a rule is changed, report that the old heldout
numbers no longer apply.
"""

from __future__ import annotations

import re
from collections import Counter
from dataclasses import dataclass
from pathlib import Path
from typing import List, Optional

# --------------------------------------------------------------------------
# Confidence score per rule (more specific -> higher)
# --------------------------------------------------------------------------

CONF = {
    "A5dup": 0.99,   # duplicate case label inside one case block
    "WIDTH": 0.97,   # binary literal shorter than the declared width
    "A2": 0.96,      # nonblocking '<=' in a combinational always
    "IFNEG": 0.95,   # negated if condition: if (!...)
    "A1": 0.94,      # blocking '=' in an always with clk (posedge/negedge)
    "SENS1": 0.93,   # always @(one_signal) - suspicious sensitivity list
    "NEG_RHS": 0.91, # assign ... = ~(...)
    "A5v": 0.90,     # case label value
    "A1e": 0.89,     # edge-triggered always header
    "INITv": 0.88,   # assignment value in an initial block
    "CMP": 0.80,     # comparison operator
    "A4": 0.78,      # if using bitwise '&'
    "SENS": 0.75,    # multi-signal sensitivity list without '*'
    "ASSIGN": 0.70,  # assign line (generic)
    "A2s": 0.60,     # always @(*) header (generic)
    "A5": 0.50,      # case header (generic)
    "IF": 0.50,      # if line (generic)
    "EXPR": 0.48,    # assignment with an operator (generic)
    "INIT": 0.40,    # initial block (generic)
}


@dataclass
class Suspect:
    line: int
    signal: Optional[str] = None
    reason: str = ""
    confidence: float = 0.0
    rule: str = ""
    evidence: Optional[str] = None


# --------------------------------------------------------------------------
# Pattern matching
# --------------------------------------------------------------------------

CASE_ITEM = re.compile(r"^\s*(\d+'[hHdDbB][0-9a-fA-FxXzZ_]+|\d+)\s*:")
CASE_HDR = re.compile(r"\bcase[zx]?\b\s*\(")
SIZED_BIN = re.compile(r"(\d+)'[bB]([01xXzZ]+)")
SENS_SINGLE = re.compile(r"always\s*@\s*\(\s*([A-Za-z_]\w*)\s*\)")
CMP_OP = re.compile(r"(?<![<>=!])(==|!=|<=|>=|<|>)(?![=])")
_ASSIGN_LHS = re.compile(r"^\s*[\w$]+\s*(?:\[[^\]]*\]\s*)?(?:,.*)?$")
_ALWAYS_HDR = re.compile(r"\b(?:always|always_ff|always_latch|always_comb)\b")


def _parse_int_token(tok: str) -> Optional[int]:
    """Integer value of a case token (`4'h1`, `3'd2`, `5`); None for x/z."""
    m = re.fullmatch(r"(\d+)'([hHdDbB])([0-9a-fA-FxXzZ_]+)", tok)
    if m:
        base = {"h": 16, "d": 10, "b": 2}[m.group(2).lower()]
        digits = m.group(3)
        if re.search(r"[xXzZ]", digits):
            return None
        try:
            return int(digits, base)
        except ValueError:
            return None
    if re.fullmatch(r"\d+", tok):
        return int(tok)
    return None


def _case_duplicates(lines: List[str]) -> dict:
    """Line -> token for case labels whose value appears more than once.

    Only within the same case block. Used because the `case_value` mutation
    often produces duplicate labels (e.g. `4'h3` -> `4'h2` when `4'h2`
    already exists).
    """
    dup: dict = {}
    stack: List[list] = []
    for i, line in enumerate(lines, 1):
        if CASE_HDR.search(line):
            stack.append([])
        m = CASE_ITEM.match(line)
        if m and stack:
            stack[-1].append((i, m.group(1)))
        if re.search(r"\bendcase\b", line) and stack:
            block = stack.pop()
            vals = [(ln, tok, _parse_int_token(tok)) for ln, tok in block]
            cnt = Counter(v for _, _, v in vals if v is not None)
            for ln, tok, v in vals:
                if v is not None and cnt[v] > 1:
                    dup[ln] = tok
    return dup


def _block_kind(lines: List[str], i: int) -> Optional[str]:
    """Kind of always block containing the line at index `i`: 'posedge'|'comb'|'seq'|None.

    Based on a `begin`/`end` stack so that it is correct for nested blocks.
    """
    stack: List[str] = []
    cur: Optional[str] = None
    for ln in lines[: i + 1]:
        s = ln.strip()
        if _ALWAYS_HDR.search(s):
            kind = None
            if re.search(r"\b(?:always|always_ff)\s*@\s*\(\s*(?:posedge|negedge)", s, re.I):
                kind = "posedge"
            elif re.search(r"\balways_comb\b|\b(?:always|always_latch)\s*@\s*\(?\s*\*", s):
                kind = "comb"
            elif re.match(r"\b(?:always|always_latch|always_ff)\b", s):
                kind = "seq"
            if kind is not None:
                if "begin" in s:
                    stack.append(kind)
                else:
                    cur = kind
            continue
        if "begin" in s:
            stack.append(stack[-1] if stack else cur)
            continue
        if re.match(r"^\s*end\b", s) or s == "end":
            if stack:
                stack.pop()
            cur = stack[-1] if stack else None
    return stack[-1] if stack else cur


def _is_comparison(line: str) -> bool:
    """True if the line contains a comparison operator (not an assignment <= / >=)."""
    for m in CMP_OP.finditer(line):
        tok = m.group(1)
        if tok in ("<=", ">=") and _ASSIGN_LHS.fullmatch(line[: m.start()]):
            continue  # this is a nonblocking/blocking assignment, not a comparison
        return True
    return False


# --------------------------------------------------------------------------
# Localizer
# --------------------------------------------------------------------------


class Localizer:
    def __init__(self, topk: int = 10):
        self.topk = topk

    def localize(self, buggy_path):
        p = Path(buggy_path)
        text = p.read_text(errors="ignore")
        return self.localize_text(text)

    def localize_text(self, text: str, unique_lines: bool = True) -> List[Suspect]:
        """Suspicious lines, at most `topk`, ordered from the highest score.

        `unique_lines=True` (default): each line appears only once, using the
        rule with the highest score; other rules that also match are recorded
        in `reason`. Before 5 Nov 2026 one line could take 2-3 slots (e.g.
        NEG_RHS + ASSIGN for the same line), so the "top-10" held fewer than
        10 distinct lines. This is an output format fix, not a change to the
        rules/scores. `unique_lines=False` is only for evaluating the
        "no operator-specific rules" variant (eval/localizer_eval.py).
        """
        lines = text.splitlines()
        res: List[Suspect] = []

        def add(line: int, rule: str, reason: str, evidence: str):
            res.append(
                Suspect(
                    line=line,
                    reason=reason,
                    rule=rule,
                    confidence=CONF.get(rule, 0.5),
                    evidence=evidence.strip()[:60],
                )
            )

        dup = _case_duplicates(lines)

        for i, l in enumerate(lines, 1):
            s = l.strip()
            low = l.lower()

            # --- duplicate case label (strongest) --------------------------
            if i in dup:
                add(i, "A5dup", f"duplicate case label: {dup[i]}", s)

            # --- truncated binary literal ----------------------------------
            for m in SIZED_BIN.finditer(l):
                width, digits = int(m.group(1)), m.group(2)
                if width > 1 and len(digits) == width - 1:
                    add(i, "WIDTH", f"literal {m.group(0)} is only {len(digits)} bits (width {width})", s)
                    break

            # --- always block context --------------------------------------
            if _ALWAYS_HDR.search(s):
                if re.search(r"\bposedge\b|\bnegedge\b", l):
                    add(i, "A1e", "edge-triggered always block (posedge/negedge)", s)
                elif re.search(r"@\s*\(\s*\*\s*\)", l) or re.search(r"@\s*\*\s*$", l) or "always_comb" in low:
                    add(i, "A2s", "combinational always @(*) block", s)
                else:
                    sm = SENS_SINGLE.search(l)
                    if sm:
                        add(i, "SENS1", f"always @({sm.group(1)}) - probably should be @(*)", s)
                    elif "@" in l:
                        add(i, "SENS", "multi-signal sensitivity list without '*'", s)

            # --- assignment inside a block ---------------------------------
            kind = _block_kind(lines, i - 1)
            if kind == "posedge":
                if re.match(r"^\s*(?:[\w$]+\s*(?:\[[^\]]*\]\s*)?|\{[^{}]*\}\s*)=(?!=)", l) and "assign" not in l:
                    add(i, "A1", "blocking '=' in a clocked always block", s)
            elif kind == "comb":
                if re.search(r"<=(?!=)", l) and "assign" not in l:
                    add(i, "A2", "nonblocking '<=' in a combinational always block", s)

            # --- if conditions ----------------------------------------------
            if re.search(r"\bif\s*\(\s*!", l):
                add(i, "IFNEG", "negated if condition (if (!...))", s)
            if re.search(r"\bif\b", l) and "&" in l and "&&" not in l:
                add(i, "A4", "if condition uses bitwise '&'", s)
            if re.search(r"\bif\b", l):
                add(i, "IF", "if line", s)

            # --- assign -----------------------------------------------------
            if re.match(r"^\s*assign\b", l):
                if re.search(r"=\s*~", l):
                    add(i, "NEG_RHS", "assign with a negated RHS (~...)", s)
                add(i, "ASSIGN", "assign line", s)

            # --- comparison -------------------------------------------------
            if _is_comparison(l):
                add(i, "CMP", "comparison operator", s)

            # --- assignment with an operator (generic) ----------------------
            if (
                re.search(r"[+\-*/&|^]", l)
                and "=" in l
                and "assign" not in l
                and not re.search(r"\bif\b", l)
                and not re.search(r"\bcase\b", l)
            ):
                add(i, "EXPR", "assignment with an operator", s)

            # --- case / initial ---------------------------------------------
            if re.search(r"\bcase[zx]?\b", l):
                add(i, "A5", "case statement", s)
            if CASE_ITEM.match(l):
                add(i, "A5v", "case label value", s)
            if re.search(r"\binitial\b", l):
                add(i, "INIT", "initial block", s)
                # Single-line form: `initial Q = 1;`
                if re.search(r"\binitial\b[^=;]*=(?!=)", l):
                    add(i, "INITv", "assignment value in an initial block", s)
                else:
                    # Two-line form: `initial` then `Q = 1;` on the next line.
                    for j in range(i, min(len(lines), i + 2)):
                        ll = lines[j] if j < len(lines) else ""
                        if "=" in ll and "initial" not in ll:
                            add(j + 1, "INITv", "assignment value in an initial block", ll.strip())
                            break

        # dedup: keep the highest score per (line, rule)
        best: dict = {}
        for x in res:
            k = (x.line, x.rule)
            if k not in best or x.confidence > best[k].confidence:
                best[k] = x
        outl = list(best.values())
        outl.sort(key=lambda x: (-x.confidence, x.line, x.rule))
        if unique_lines:
            outl = unique_by_line(outl)
        return outl[: self.topk]

    def localize_wide(self, text: str) -> List[Suspect]:
        """List for escalation: every line matching a rule, then the remaining code lines.

        Used by the Orchestrator after one Agent B round fails. Agent A is
        deterministic, so repeating `localize_text` on the same code yields the
        same list; the only option is to widen it. Rules and scores are
        unchanged, so this does not break the freeze.
        """
        ranked = Localizer(topk=len(text.splitlines()) * 20 + 1).localize_text(text)
        seen = {s.line for s in ranked}
        rest = [
            Suspect(line=n, reason="other code line (escalation)", confidence=0.1, rule="WIDE")
            for n in body_code_lines(text)
            if n not in seen
        ]
        return ranked + rest


_NON_CODE_LINE = re.compile(r"^\s*(//.*)?$|^\s*(end|endcase|endmodule|begin|else)\b\s*(//.*)?$")


def body_code_lines(text: str) -> List[int]:
    """Line numbers of code in the module body (after the port list)."""
    lines = text.splitlines()
    start = 0
    for i, l in enumerate(lines):
        if re.search(r"\)\s*;", l):
            start = i + 1
            break
    return [i + 1 for i in range(start, len(lines)) if not _NON_CODE_LINE.match(lines[i])]


def unique_by_line(ranked: List[Suspect]) -> List[Suspect]:
    """Keep the first entry (highest score) per line, order preserved."""
    first: dict = {}
    extra: dict = {}
    for s in ranked:
        if s.line not in first:
            first[s.line] = s
        else:
            extra.setdefault(s.line, []).append(s.rule)
    out = []
    for ln, s in first.items():
        if ln in extra:
            s = Suspect(line=s.line, signal=s.signal, reason=f"{s.reason} (also matches: {', '.join(extra[ln])})",
                        confidence=s.confidence, rule=s.rule, evidence=s.evidence)
        out.append(s)
    return out


def main():
    import sys
    if len(sys.argv) < 3 or sys.argv[1] != "--file":
        return
    for x in Localizer().localize(sys.argv[2]):
        print(f"L{x.line}:{x.rule} {x.confidence:.2f} {x.reason}")


if __name__ == "__main__":
    main()
