"""Bug injection engine (mutation engine) for VeriFix.

Its job: from one correct `_ref.sv`, produce a broken version that the
testbench proves is genuinely broken.

Every mutation must yield **ground truth**: the line number where the
bug is inserted. That number is what is used to score Agent A.

Hard rules:
  - A mutation may touch only 1 line.
  - If a line cannot be changed without breaking syntax, the operator
    is considered to fail on that line (try another operator).
  - The final result must be validated: it compiles AND the testbench
    must FAIL. If it PASSES, the mutation is not used (not a real bug).

Two code styles must be handled:
  - continuous: `assign out = ...;`
  - sequential: `always @(posedge clk)` / `always @(*)`
"""

from __future__ import annotations

import re
from dataclasses import dataclass, field
from typing import Callable

# --------------------------------------------------------------------------
# Data structures
# --------------------------------------------------------------------------


@dataclass
class Mutation:
    """A single bug candidate."""

    name: str
    description: str
    text: str
    line: int  # 1-based, localization ground truth
    detail: str
    extra: dict = field(default_factory=dict)

    @property
    def ok(self) -> bool:
        return bool(self.detail)


# --------------------------------------------------------------------------
# Mutation operators
#
# Each operator: (lines, index) -> (new_line, detail) or None
# `index` is 0-based. The resulting line stays 1-based when stored.
# --------------------------------------------------------------------------

Operator = Callable[[list[str], int], "tuple[str, str] | None"]


def _keep(line: str, n: int) -> bool:
    """Skip blank lines, comments, and struct statements."""
    s = line.strip()
    if not s or s.startswith("//"):
        return False
    if re.match(r"^(typedef|struct|parameter|localparam)\b", s):
        return False
    return True


def op_logic_invert(lines: list[str], i: int) -> tuple[str, str] | None:
    """`assign {..}/out[..]/X = RHS;` -> `~(...)`  (logic inverted).

    The LHS may be a single name, a bit-select (`out[3:0]`), or a
    concatenation (`{out_hi, out_lo}`).
    """
    m = re.match(r"^(\s*assign\s+[\w{}\[\]:,.\s]*?=\s*)(.+?);(\s*(?://.*)?)$", lines[i])
    if not m:
        return None
    lhs = m.group(1)
    rhs = m.group(2).strip()
    if len(rhs) < 2:
        return None
    return f"{lhs}~({rhs});{m.group(3)}", f"assign dibalik: {lhs.strip()} = ~({rhs})"


_OP_MAP = {"^": "&", "&": "|", "|": "^", "+": "-", "-": "+", "*": "/",
           "<<": ">>", ">>": "<<"}


def op_op_swap(lines: list[str], i: int) -> tuple[str, str] | None:
    """`a ^ b` -> `a & b`, `a << b` -> `a >> b`  (operators swapped)"""
    m = re.search(
        r"[A-Za-z0-9_\]\)]\s*(<<|>>|[\^&*+\-])\s*[A-Za-z0-9_\(\[]",
        lines[i],
    )
    if not m:
        return None
    old = m.group(1)
    new = _OP_MAP.get(old)
    if not new:
        return None
    out = lines[i][: m.start(1)] + new + lines[i][m.end(1) :]
    return out, f"operator {old} -> {new}"


def op_paren_drop(lines: list[str], i: int) -> tuple[str, str] | None:
    """`~(a ^ b)` -> `~a ^ b`  (wrong precedence, classic bug)"""
    m = re.search(r"~\s*\(([^()]+)\)", lines[i])
    if not m:
        return None
    inner = m.group(1).strip()
    if not re.search(r"[\^&|+]", inner):
        return None
    out = lines[i][: m.start()] + "~" + inner + lines[i][m.end() :]
    return out, f"kurung dibuang: ~({inner}) -> ~{inner}"


_CMP_MAP = {"==": "!=", "!=": "==", "<": ">=", ">": "<=", "<=": ">", ">=": "<"}
_LHS_ONLY = re.compile(r"\s*(?:[\w$]+\s*(?:\[[^\]]*\]\s*)?|\{[^{}]*\}\s*)(?:,.*)?")


def op_cmp_flip(lines: list[str], i: int) -> tuple[str, str] | None:
    """`a == b` -> `a != b`  (comparison flipped)

    Careful: `<=`/`>=` are also used for assignment (blocking/nonblocking).
    `q <= d;` is an assignment, NOT a comparison - do not flip it.
    """
    for old, new in _CMP_MAP.items():
        m = re.search(rf"(?<![<>=!]){re.escape(old)}(?![=])", lines[i])
        if not m:
            continue
        # If `<=`/`>=` sits in the assignment LHS position (single ident/concat
        # at the start of the line), treat it as an assignment, not a comparison.
        if old in ("<=", ">="):
            pre = lines[i][: m.start()]
            if re.fullmatch(_LHS_ONLY, pre):
                continue
        out = lines[i][: m.start()] + new + lines[i][m.end() :]
        return out, f"perbandingan {old} -> {new}"
    return None


def op_width_truncate(lines: list[str], i: int) -> tuple[str, str] | None:
    """`8'b10101010` -> `8'b1010101`  (narrower literal)"""
    m = re.search(r"(\d+)'([bBdDhH])([01xXzZ_]+)", lines[i])
    if not m:
        return None
    width, base, digits = m.group(1), m.group(2), m.group(3)
    if len(digits) < 2 or "_" in digits or base.lower() != "b":
        return None
    out = lines[i][: m.start(3)] + digits[:-1] + lines[i][m.end(3) :]
    return out, f"literal dipotong: {width}'b{digits} -> {width}'b{digits[:-1]}"


def op_blocking_swap(lines: list[str], i: int) -> tuple[str, str] | None:
    """Inside `always @(posedge ...)`: `=` -> `<=`  (blocking in a clocked block)"""
    if not _in_posedge(lines, i):
        return None
    m = re.match(r"^(\s*\w+\s*)=(?!=)(.*)$", lines[i])
    if not m:
        return None
    return f"{m.group(1)}<={m.group(2)}", "blocking -> nonblocking di always posedge"


def op_nonblocking_swap(lines: list[str], i: int) -> tuple[str, str] | None:
    """Inside a combinational or posedge always: `<=` -> `=`.

    Both are classic bugs: `<=` used in combinational logic, or
    `<=` replaced by `=` in sequential logic (e.g. a double update
    then uses the old vs new value, a race).
    """
    if not (_in_combinational(lines, i) or _in_posedge(lines, i)):
        return None
    m = re.match(r"^(\s*\w+\s*)<=(?!=)(.*)$", lines[i])
    if not m:
        return None
    return f"{m.group(1)}={m.group(2)}", "nonblocking -> blocking di always"


def op_posedge_to_negedge(lines: list[str], i: int) -> tuple[str, str] | None:
    """`always @(posedge clk)` -> `always @(negedge clk)` (wrong edge)"""
    m = re.search(r"\bposedge\b", lines[i])
    if not m:
        return None
    out = lines[i][: m.start()] + "negedge" + lines[i][m.end() :]
    return out, "posedge -> negedge"


_HEX_DIGIT = "0123456789abcdef"


def _label_toggle(tok: str) -> str | None:
    """Flip 1 bit of a case label: `4'h3` -> `4'h2`, `0:` -> `1:`. None for x/z."""
    if "'" in tok:
        left, right = tok.split("'", 1)
        base = right[0].lower()
        digits = right[1:]
        if base not in ("h", "b", "d"):
            return None
        if re.search(r"[xXzZ_]", digits):
            return None
        try:
            iv = int(digits, {"h": 16, "b": 2, "d": 10}[base]) ^ 1
            nd = {
                "h": format(iv, "x"),
                "b": format(iv, "b"),
                "d": str(iv),
            }[base].zfill(len(digits))
        except ValueError:
            return None
        return f"{left}'{base}{nd}"
    if re.fullmatch(r"\d+", tok):
        return str(int(tok) ^ 1)
    return None


def op_case_value(lines: list[str], i: int) -> tuple[str, str] | None:
    """Change the value of a case item label: `4'h3:` -> `4'h2:`, `0:` -> `1:`."""
    m = re.match(r"^(\s*)(\d+'[hHdDbB][0-9a-fA-FxXzZ_]+|\d+)\s*:", lines[i])
    if not m:
        return None
    tok = m.group(2)
    if "x" in tok.lower() or "z" in tok.lower():
        return None
    new_tok = _label_toggle(tok)
    if new_tok is None or new_tok == tok:
        return None
    return f"{m.group(1)}{new_tok}:" + lines[i][m.end():], f"label case {tok} -> {new_tok}"


def _split_if_cond(line: str):
    """`if (A) ...` -> (prefix up to the opening paren, condition, rest of line)"""
    m = re.match(r"^(\s*(?:else\s+)?if\s*\()", line)
    if not m:
        return None
    start = m.end() - 1
    depth = 0
    for k in range(start, len(line)):
        if line[k] == "(":
            depth += 1
        elif line[k] == ")":
            depth -= 1
            if depth == 0:
                return m.group(1), line[start + 1 : k], line[k + 1 :]
    return None


def op_if_negate(lines: list[str], i: int) -> tuple[str, str] | None:
    """`if (x)` -> `if (!(x))`  (condition inverted - wrong guard)"""
    sp = _split_if_cond(lines[i])
    if not sp:
        return None
    pre, cond, rest = sp
    cond = cond.strip()
    if not cond:
        return None
    return f"{pre}!({cond})){rest}", f"kondisi if dibalik: {cond} -> !({cond})"


_SENSIBLE_IDENT = re.compile(r"\b([A-Za-z_]\w*)\b")


def op_initial_value(lines: list[str], i: int) -> tuple[str, str] | None:
    """`initial out = 0;` -> `initial out = 1;`  (wrong initial reset value).

    Also handles the two-line pattern: the `initial` line above, the value on
    its own line. Some testbenches (e.g. Prob053) can only catch the mutation
    through the register's initial value because the state is observed pre-NBA.
    """
    m = re.match(r"^(\s*initial\s+[\w{}\[\]:,.\s]*?=\s*)([^;]+?)(;.*)$", lines[i])
    if m:
        val = m.group(2).strip()
        nv = _label_toggle(val)
        if nv and nv != val:
            return f"{m.group(1)}{nv}{m.group(3)}", f"nilai initial {val} -> {nv}"
        return None

    # two-line pattern: `initial` (line above) + `q = value;`
    m = re.match(r"^(\s*[\w{}\[\]:,.\s]*?=\s*)([^;]+?)(;.*)$", lines[i])
    if not m:
        return None
    j = i - 1
    while j >= 0 and not lines[j].strip():
        j -= 1
    if j < 0 or not re.search(r"\binitial\b", lines[j]):
        return None
    val = m.group(2).strip()
    nv = _label_toggle(val)
    if nv is None or nv == val:
        return None
    return f"{m.group(1)}{nv}{m.group(3)}", f"nilai initial {val} -> {nv}"


def op_sens_drop(lines: list[str], i: int) -> tuple[str, str] | None:
    """`always @(*)` -> `always @(only 1 signal)` (incomplete sensitivity list).

    The block no longer re-evaluates on changes of the other signals -> stale
    output, exposed by the testbench. Only for plain `always @(*)`/`@*`.

    Note: `@(*)` must be **replaced**, not appended to. The old version appended
    `@(sig)`, producing `always @(*) begin@(out)` - not a sensitivity drop but
    a wild event control.
    """
    m = re.match(
        r"^(\s*)always\s*@\s*(?:\(\s*\*\s*\)|\*)\s*(begin\b\s*)?",
        lines[i],
    )
    if not m:
        return None
    indent = m.group(1)
    begin = m.group(2) or ""
    rest = lines[i][m.end():]
    # take the first identifier on the next line as the signal "still watched"
    # -> the rest are dropped.
    j = i + 1
    while j < len(lines) and not lines[j].strip():
        j += 1
    if j >= len(lines):
        return None
    idm = _SENSIBLE_IDENT.search(lines[j])
    if not idm:
        return None
    sig = idm.group(1)
    head = f"{indent}always @({sig})"
    if begin:
        head += " begin"
    return f"{head}{rest}", f"sensitivitas dipersempit ke {sig}"


_ALWAYS_HDR = re.compile(r"\b(?:always|always_ff|always_latch|always_comb)\b")


def _block_kind(lines: list[str], i: int) -> str | None:
    """Kind of always block containing line i: 'posedge' | 'comb' | 'seq' | None.

    Used for stack-based begin/end context detection - robust to if/case
    blocks nested inside always (the old solution stopped at the first `end`,
    which is wrong for nested blocks).
    """
    stack: list[str] = []
    cur: str | None = None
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
        if re.match(r"^\s*end\s", s) or s == "end":
            if stack:
                stack.pop()
            cur = stack[-1] if stack else None

    return stack[-1] if stack else cur


def _in_posedge(lines: list[str], i: int) -> bool:
    return _block_kind(lines, i) == "posedge"


def _in_combinational(lines: list[str], i: int) -> bool:
    return _block_kind(lines, i) == "comb"


# These descriptions/details are answer-key text stored in the hashed dataset;
# keep them unchanged (see Documentation/FROZEN.md §4; the code freeze was lifted 2026-12-07).
OPERATORS: dict[str, tuple[str, Operator]] = {
    "logic_invert": ("assign dibalik dengan operator NOT", op_logic_invert),
    "op_swap": ("operator bitwise/aritmetik/shift tertukar", op_op_swap),
    "paren_drop": ("kurung dibuang, precedence berubah", op_paren_drop),
    "cmp_flip": ("operator perbandingan dibalik", op_cmp_flip),
    "width_truncate": ("literal biner dipotong satu digit", op_width_truncate),
    "blocking_to_nonblocking": ("blocking dipakai di always posedge", op_blocking_swap),
    "nonblocking_to_blocking": ("nonblocking dipakai di always kombi/posedge", op_nonblocking_swap),
    "posedge_to_negedge": ("edge clock dibalik posedge/negedge", op_posedge_to_negedge),
    "case_value": ("nilai label case diubah", op_case_value),
    "if_negate": ("kondisi if dibalik", op_if_negate),
    "sens_drop": ("sensitivity list dipersempit", op_sens_drop),
    "initial_value": ("nilai inisialisasi register diubah", op_initial_value),
}


# --------------------------------------------------------------------------
# Engine
# --------------------------------------------------------------------------


def to_candidate(ref_text: str) -> str:
    """`_ref.sv` contains module RefModule; the candidate must be named TopModule."""
    return re.sub(r"\bmodule\s+RefModule\b", "module TopModule", ref_text)


def mutate(text: str, only: list[str] | None = None) -> list[Mutation]:
    """Produce all mutation candidates for one source text.

    Every operator is tried on every line, so one source can produce
    many bug pairs.
    """
    lines = text.split("\n")
    names = only or list(OPERATORS)
    out: list[Mutation] = []

    for name in names:
        if name not in OPERATORS:
            raise KeyError(f"operator tidak dikenal: {name}")
        desc, fn = OPERATORS[name]
        for i, line in enumerate(lines):
            if not _keep(line, i):
                continue
            try:
                res = fn(lines, i)
            except Exception:
                res = None
            if res is None:
                continue
            new_line, detail = res
            if new_line == line:
                continue
            patched = list(lines)
            patched[i] = new_line
            out.append(
                Mutation(
                    name=name,
                    description=desc,
                    text="\n".join(patched),
                    line=i + 1,
                    detail=f"{detail} (baris {i + 1})",
                )
            )
    return out


def diff_line(original: str, mutated: str) -> int | None:
    """1-based number of the line that differs between two texts, or None."""
    a, b = original.split("\n"), mutated.split("\n")
    if len(a) != len(b):
        return None
    for i, (x, y) in enumerate(zip(a, b)):
        if x != y:
            return i + 1
    return None
