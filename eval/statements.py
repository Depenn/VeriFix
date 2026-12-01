"""Split Verilog code into statements, for the phase 8 analysis (Rencana.md, K4).

Only used during analysis, never by the pipeline, and it does not change
Agent A output. The question: if the bug line is not in the top-10, does Agent A still
point at the correct statement? Example Prob069: lines 9-12 are one `assign`.

This split is token-based, not a full parser. Statement boundaries: `;` outside parentheses,
the closing parenthesis of a header (`if (...)`, `case (...)`, `for (...)`, `always @(...)`), and block
keywords (`begin`, `end`, `else`, ...). An `if` body without `begin` counts as its own statement.
"""

from __future__ import annotations

import re
from typing import List, Tuple

_HEADER = {"if", "case", "casez", "casex", "for", "while", "repeat", "always", "always_ff", "always_latch"}
_STANDALONE = {
    "begin", "end", "else", "endcase", "endmodule", "fork", "join", "generate", "endgenerate",
    "always_comb", "initial", "endfunction", "endtask",
}
_TOKEN = re.compile(r"[A-Za-z_$][\w$]*|\S")


def _blank_comments_and_strings(code: str) -> str:
    """Comments and strings become spaces; newlines are kept so line numbers stay valid."""
    def blank(m: re.Match) -> str:
        return re.sub(r"[^\n]", " ", m.group(0))
    return re.sub(r'/\*.*?\*/|//[^\n]*|"(?:\\.|[^"\\\n])*"', blank, code, flags=re.S)


def statement_spans(code: str) -> List[Tuple[int, int]]:
    """List of (start line, end line) for each statement, in order, 1-based."""
    spans: List[Tuple[int, int]] = []
    start = None
    last = 0
    depth = 0
    in_header = False
    prev = ""

    def close(end: int) -> None:
        nonlocal start, in_header
        if start is not None:
            spans.append((start, end))
        start = None
        in_header = False

    for number, line in enumerate(_blank_comments_and_strings(code).splitlines(), 1):
        for token in _TOKEN.findall(line):
            if depth == 0 and token in _STANDALONE:
                close(last)
                spans.append((number, number))
                last, prev = number, token
                continue
            if start is None:
                start = number
            last = number
            if depth == 0 and token in _HEADER:
                in_header = True
            elif token in "([{":
                depth += 1
            elif token in ")]}":
                depth = max(0, depth - 1)
                if depth == 0 and in_header and token == ")":
                    close(number)
            elif depth == 0 and token == ";":
                close(number)
            elif depth == 0 and in_header and token == "*" and prev == "@":
                close(number)
            prev = token
    close(last)
    return spans


def same_statement_lines(code: str, line: int) -> set:
    """All lines of the statement that touches `line`; contains `line` itself."""
    out = {line}
    for lo, hi in statement_spans(code):
        if lo <= line <= hi:
            out.update(range(lo, hi + 1))
    return out


def statement_pointed(code: str, bug_line: int, suspects: List[int]) -> bool:
    """Is there a suspect line in the same statement as the bug line?"""
    lines = same_statement_lines(code, bug_line)
    return any(s in lines for s in suspects)
