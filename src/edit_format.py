"""Agent B v3 edit format + guard v2 (Blueprint v3 §4.3).

The model does not rewrite the module. It sends one or more blocks:

    EDIT 235-235
    OLD:
        if (!(n380)) n463 <= n317;
    NEW:
        if (n380) n463 <= n317;
    END

- Line numbers refer to the numbered listing in the prompt. OLD must match the
  contents of those lines (leading/trailing whitespace is ignored), so a wrong
  number is caught and duplicate lines (e.g. duplicate case labels, Prob113) are
  unambiguous.
- NEW may be longer (adding statements is allowed) or empty (delete).

Guard v2:
- every edited line must be inside `allowed` (K4: the fragment containing the bug;
  K1: the whole module);
- at most `MAX_CHANGED_LINES` changed lines per attempt;
- blocks must not overlap, and at least one block must actually change something.
Token growth is no longer a gate (it is recorded as a metric elsewhere).
"""

from __future__ import annotations

import difflib
import re
from dataclasses import dataclass, field
from typing import Iterable, List, Optional, Tuple

MAX_CHANGED_LINES = 5

_BLOCK = re.compile(
    r"^[ \t]*EDIT[ \t]+(\d+)(?:[ \t]*-[ \t]*(\d+))?[ \t]*\r?\n"
    r"[ \t]*OLD:[ \t]*\r?\n(.*?)"
    r"^[ \t]*NEW:[ \t]*\r?\n(.*?)"
    # END may be missing if the block ends at the end of the reply or before the
    # next EDIT (25 Nov trial: the model forgot END on the last line).
    r"(?:^[ \t]*END[ \t]*$|(?=^[ \t]*EDIT[ \t]+\d)|\Z)",
    re.S | re.M,
)


@dataclass
class Hunk:
    first: int
    last: int
    old: List[str]
    new: List[str]

    def _ops(self):
        a, b = [_norm(x) for x in self.old], [_norm(x) for x in self.new]
        return [op for op in difflib.SequenceMatcher(a=a, b=b, autojunk=False).get_opcodes() if op[0] != "equal"]

    @property
    def size(self) -> int:
        """Lines that ACTUALLY change inside the block, not the block length.

        The 25 Nov trial: the model copied the whole 17-22 snippet into OLD/NEW but
        changed only one line; counting block length rejected a correct fix.
        """
        return sum(max(i2 - i1, j2 - j1) for _t, i1, i2, j1, j2 in self._ops())

    def changed_lines(self) -> List[int]:
        """Original line numbers changed/deleted, or where a line is inserted."""
        out = set()
        for _t, i1, i2, _j1, _j2 in self._ops():
            out.update(range(self.first + i1, self.first + i2) if i2 > i1 else [self.first + max(0, i1 - 1)])
        return sorted(out)


@dataclass
class EditResult:
    candidate: Optional[str]
    hunks: List[Hunk] = field(default_factory=list)
    changed_lines: List[int] = field(default_factory=list)
    error: Optional[str] = None


def _lines(block: str) -> List[str]:
    out = block.split("\n")
    if out and out[-1].strip() == "":
        out = out[:-1]
    return [l.rstrip("\r") for l in out]


def parse_edits(text: str) -> List[Hunk]:
    text = re.sub(r"^```[a-zA-Z]*[ \t]*$", "", text, flags=re.M)
    hunks = []
    for m in _BLOCK.finditer(text):
        first = int(m.group(1))
        last = int(m.group(2)) if m.group(2) else first
        hunks.append(Hunk(first, last, _lines(m.group(3)), _lines(m.group(4))))
    return hunks


def _norm(s: str) -> str:
    return " ".join(s.split())


def apply_edits(code: str, text: str, allowed: Iterable[int], max_changed: int = MAX_CHANGED_LINES) -> EditResult:
    """Apply EDIT blocks from the model reply to `code`. On failure, `error` holds a
    reason that can be sent back to the model (without the answer key)."""
    allowed = set(allowed)
    lines = code.split("\n")
    trailing_nl = code.endswith("\n")
    if trailing_nl:
        lines = lines[:-1]
    hunks = parse_edits(text)
    if not hunks:
        return EditResult(None, error="no EDIT block found; reply only with EDIT/OLD/NEW/END blocks")
    hunks.sort(key=lambda h: h.first)
    prev_last = 0
    for h in hunks:
        if h.first < 1 or h.last < h.first or h.last > len(lines):
            return EditResult(None, hunks, error=f"EDIT {h.first}-{h.last}: line range outside the file (1-{len(lines)})")
        if h.first <= prev_last:
            return EditResult(None, hunks, error=f"EDIT {h.first}-{h.last} overlaps another edit")
        prev_last = h.last
        if len(h.old) != h.last - h.first + 1:
            return EditResult(None, hunks, error=f"EDIT {h.first}-{h.last}: OLD must contain exactly {h.last - h.first + 1} line(s), got {len(h.old)}")
        for k, o in enumerate(h.old):
            actual = lines[h.first - 1 + k]
            if _norm(o) != _norm(actual):
                return EditResult(None, hunks, error=f"EDIT {h.first}-{h.last}: OLD does not match line {h.first + k}, which is `{actual.strip()}`")
        outside = [ln for ln in range(h.first, h.last + 1) if ln not in allowed]
        if outside:
            return EditResult(None, hunks, error=f"EDIT {h.first}-{h.last}: lines {outside} may not be edited")
    effective = [h for h in hunks if [_norm(x) for x in h.old] != [_norm(x) for x in h.new]]
    if not effective:
        return EditResult(None, hunks, error="the edits change nothing; the bug is still there")
    total = sum(h.size for h in effective)
    if total > max_changed:
        return EditResult(None, hunks, error=f"edits change {total} lines; at most {max_changed} lines may change per attempt")
    out = list(lines)
    for h in sorted(effective, key=lambda h: -h.first):
        out[h.first - 1:h.last] = h.new
    changed = sorted({ln for h in effective for ln in h.changed_lines()})
    return EditResult("\n".join(out) + ("\n" if trailing_nl else ""), effective, changed)


def format_edit(first: int, last: int, old: List[str], new: List[str]) -> str:
    return "\n".join([f"EDIT {first}-{last}", "OLD:", *old, "NEW:", *new, "END"])


def diff_as_edits(before: str, after: str) -> Tuple[str, List[Tuple[int, int]]]:
    """Express the difference between two texts (equal line count) as per-line EDIT blocks."""
    a, b = before.split("\n"), after.split("\n")
    if len(a) != len(b):
        raise ValueError("diff_as_edits needs equal line counts")
    blocks, ranges = [], []
    for k, (x, y) in enumerate(zip(a, b), 1):
        if x != y:
            blocks.append(format_edit(k, k, [x], [y]))
            ranges.append((k, k))
    return "\n".join(blocks), ranges
