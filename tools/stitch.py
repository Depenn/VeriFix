"""Tier X assembler (Blueprint v3 §5.2, "neutral names + shuffle" version, user decision 25 Nov).

One bug pair (broken code + correct code) is planted among reference modules from
other problems, then everything is flattened into ONE `TopModule`:

- every signal name is replaced by a neutral name (`n###`) that does not reveal
  its sub-module of origin; only `clk` is shared;
- all declarations are collected at the top, then statements (assign/always/initial)
  from different sub-modules are shuffled (the order inside one sub-module stays);
- some inputs are wired to another sub-module's output of the same width
  ("chaining"), so output cones overlap;
- `RefModule` is assembled with the same plan from the correct code, so the only
  difference is the bug line.

Rationale: with a per-sub-module prefix (`u07_...`), Agent C's hint
"Output 'u07_out' has N mismatches" points straight at the bug block in EVERY
condition, giving K1 free localization (see FACTS §7, F1).

Main function: `stitch(...)` -> `Stitched`. Testbench: `tools/gen_diff_tb.py`.
"""

from __future__ import annotations

import random
import re
from dataclasses import dataclass, field
from typing import Dict, List, Optional, Tuple

KEYWORDS = frozenset("""
module endmodule input output inout wire reg logic integer int bit byte shortint longint real
parameter localparam assign always always_comb always_ff always_latch initial final
posedge negedge or and not nand nor xor xnor buf begin end if else case casez casex endcase
default for while repeat forever function endfunction task endtask typedef enum struct union
packed signed unsigned genvar generate endgenerate unique priority return void automatic
static const tri supply0 supply1
""".split())

DECL_KW = frozenset("wire reg logic integer int bit byte parameter localparam typedef genvar".split())
PROC_KW = frozenset("always always_comb always_ff always_latch initial final".split())
RESET_NAMES = {"reset": 1, "areset": 1, "ar": 1, "rst": 1, "resetn": 0, "aresetn": 0, "rst_n": 0}

_TOKEN = re.compile(
    r"""(?P<num>\d*\s*'\s*[sS]?[bBoOdDhH]\s*[0-9a-fA-FxXzZ?_]+|'[01xXzZ]\b|\d+(?:\.\d+)?)"""
    r"""|(?P<str>"(?:\\.|[^"\\])*")"""
    r"""|(?P<sys>\$[A-Za-z_]\w*)"""
    r"""|(?P<id>[A-Za-z_][A-Za-z0-9_$]*)"""
    r"""|(?P<op><<=|>>=|<=|>=|==|!=|===|!==|&&|\|\||<<|>>|\^=|\|=|&=|\+=|-=|\+\+|--|\S)"""
)


class StitchError(ValueError):
    """The module cannot be assembled (unsupported construct)."""


def strip_comments(text: str) -> str:
    """Remove comments; the line count stays the same."""
    out, i, n = [], 0, len(text)
    while i < n:
        if text.startswith("/*", i):
            j = text.find("*/", i + 2)
            j = n if j < 0 else j + 2
            out.append("\n" * text.count("\n", i, j))
            i = j
        elif text.startswith("//", i):
            j = text.find("\n", i)
            i = n if j < 0 else j
        elif text[i] == '"':
            m = re.compile(r'"(?:\\.|[^"\\])*"').match(text, i)
            j = m.end() if m else i + 1
            out.append(text[i:j])
            i = j
        else:
            out.append(text[i])
            i += 1
    return "".join(out)


def tokens(text: str) -> List[Tuple[str, str, int]]:
    """(kind, text, 1-based line number)."""
    out = []
    for m in _TOKEN.finditer(text):
        kind = m.lastgroup
        out.append((kind, m.group(), text.count("\n", 0, m.start()) + 1))
    return out


def rename_text(text: str, mapping: Dict[str, str]) -> str:
    def sub(m):
        if m.lastgroup == "id" and m.group() not in KEYWORDS:
            return mapping.get(m.group(), m.group())
        return m.group()
    return _TOKEN.sub(sub, text)


# ---------------------------------------------------------------------------
# Parsing one module
# ---------------------------------------------------------------------------


@dataclass
class Port:
    direction: str  # input / output / inout
    kind: str  # "", wire, reg, logic
    signed: bool
    range_text: str  # "" or "[7:0]"
    name: str

    @property
    def width(self) -> Optional[int]:
        if not self.range_text:
            return 1
        m = re.fullmatch(r"\[\s*(\d+)\s*:\s*(\d+)\s*\]", self.range_text)
        return abs(int(m.group(1)) - int(m.group(2))) + 1 if m else None


@dataclass
class Chunk:
    kind: str  # "decl" or "stmt"
    first: int  # first line (line number in the module text, 1-based)
    last: int


@dataclass
class Module:
    name: str
    ports: List[Port]
    chunks: List[Chunk]
    lines: List[str]  # module text without comments, per line
    identifiers: List[str]  # order of appearance, no duplicates

    def chunk_text(self, c: Chunk) -> List[str]:
        return [l.rstrip() for l in self.lines[c.first - 1:c.last]]


def _skip_balanced(toks, i, open_ch, close_ch):
    assert toks[i][1] == open_ch
    depth = 0
    while i < len(toks):
        if toks[i][1] == open_ch:
            depth += 1
        elif toks[i][1] == close_ch:
            depth -= 1
            if depth == 0:
                return i + 1
        i += 1
    raise StitchError(f"unbalanced {open_ch}")


def _skip_to_semicolon(toks, i):
    depth = 0
    while i < len(toks):
        t = toks[i][1]
        if t in "([{":
            depth += 1
        elif t in ")]}":
            depth -= 1
        elif t == ";" and depth == 0:
            return i + 1
        i += 1
    raise StitchError("missing ';'")


def _parse_stmt(toks, i):
    if i >= len(toks):
        raise StitchError("statement expected")
    t = toks[i][1]
    if t in ("unique", "priority"):
        return _parse_stmt(toks, i + 1)
    if t == "begin":
        i += 1
        if i < len(toks) and toks[i][1] == ":":
            i += 2
        while i < len(toks) and toks[i][1] != "end":
            i = _parse_stmt(toks, i)
        if i >= len(toks):
            raise StitchError("missing end")
        i += 1
        if i < len(toks) and toks[i][1] == ":":
            i += 2
        return i
    if t in ("case", "casez", "casex"):
        depth = 0
        while i < len(toks):
            w = toks[i][1]
            if w in ("case", "casez", "casex"):
                depth += 1
            elif w == "endcase":
                depth -= 1
                if depth == 0:
                    return i + 1
            i += 1
        raise StitchError("missing endcase")
    if t == "if":
        i = _skip_balanced(toks, i + 1, "(", ")")
        i = _parse_stmt(toks, i)
        if i < len(toks) and toks[i][1] == "else":
            i = _parse_stmt(toks, i + 1)
        return i
    if t in ("for", "while", "repeat"):
        i = _skip_balanced(toks, i + 1, "(", ")")
        return _parse_stmt(toks, i)
    if t == "forever":
        return _parse_stmt(toks, i + 1)
    if t in ("@", "#"):
        i += 1
        if toks[i][1] == "(":
            i = _skip_balanced(toks, i, "(", ")")
        else:
            i += 1
        return _parse_stmt(toks, i)
    if t == ";":
        return i + 1
    return _skip_to_semicolon(toks, i)


def _parse_ports(toks) -> List[Port]:
    items, cur, depth = [], [], 0
    for tk in toks:
        if tk[1] in "([{":
            depth += 1
        elif tk[1] in ")]}":
            depth -= 1
        if tk[1] == "," and depth == 0:
            items.append(cur)
            cur = []
        else:
            cur.append(tk)
    if cur:
        items.append(cur)
    ports: List[Port] = []
    prev = None
    for it in items:
        words = [t[1] for t in it]
        if not words:
            continue
        if words[0] in ("input", "output", "inout"):
            direction, k = words[0], 1
            kind = ""
            if k < len(words) and words[k] in ("wire", "reg", "logic"):
                kind, k = words[k], k + 1
            signed = k < len(words) and words[k] == "signed"
            if signed:
                k += 1
            rng = ""
            if k < len(words) and words[k] == "[":
                j = words.index("]", k)
                rng = "".join(words[k:j + 1])
                k = j + 1
            if k != len(words) - 1:
                raise StitchError(f"unsupported port declaration: {' '.join(words)}")
            prev = Port(direction, kind, signed, rng, words[k])
            ports.append(prev)
        else:
            if prev is None or len(words) != 1:
                raise StitchError(f"unsupported port declaration: {' '.join(words)}")
            ports.append(Port(prev.direction, prev.kind, prev.signed, prev.range_text, words[0]))
    return ports


def parse_module(text: str) -> Module:
    clean = strip_comments(text)
    toks = tokens(clean)
    words = [t[1] for t in toks]
    if words.count("module") != 1:
        raise StitchError("exactly one module expected")
    i = words.index("module")
    name = words[i + 1]
    if words[i + 2] != "(":
        raise StitchError("ANSI header '(' expected")
    j = _skip_balanced(toks, i + 2, "(", ")")
    ports = _parse_ports(toks[i + 3:j - 1])
    if words[j] != ";":
        raise StitchError("';' after header expected")
    k = j + 1
    end = words.index("endmodule")
    body = toks[k:end]
    chunks: List[Chunk] = []
    typedefs = set()
    p = 0
    while p < len(body):
        w = body[p][1]
        if w in DECL_KW or w in typedefs:
            q = _skip_to_semicolon(body, p)
            kind = "decl"
            if w == "typedef":
                typedefs.add(body[q - 2][1])  # `typedef ... Name;`
        elif w == "assign":
            q = _skip_to_semicolon(body, p)
            kind = "stmt"
        elif w in PROC_KW:
            q = p + 1
            if w in ("always", "always_ff", "always_latch") and q < len(body) and body[q][1] == "@":
                q += 1
                q = _skip_balanced(body, q, "(", ")") if body[q][1] == "(" else q + 1
            q = _parse_stmt(body, q)
            kind = "stmt"
        else:
            raise StitchError(f"unsupported module item starting with '{w}' (line {body[p][2]})")
        chunks.append(Chunk(kind, body[p][2], body[q - 1][2]))
        p = q
    # Two items on the same line are merged into one chunk.
    merged: List[Chunk] = []
    for c in chunks:
        if merged and c.first <= merged[-1].last:
            m = merged[-1]
            merged[-1] = Chunk("stmt" if "stmt" in (m.kind, c.kind) else "decl", m.first, max(m.last, c.last))
            if m.kind != c.kind:
                raise StitchError("declaration and statement share a line")
        else:
            merged.append(c)
    seen, idents = set(), []
    for kind, t, _ln in toks:
        if kind == "id" and t not in KEYWORDS and t != name and t not in seen:
            seen.add(t)
            idents.append(t)
    return Module(name, ports, merged, clean.splitlines(), idents)


# ---------------------------------------------------------------------------
# Assembly
# ---------------------------------------------------------------------------


@dataclass
class SubInfo:
    problem: str
    role: str  # "target" / "filler"
    rename: Dict[str, str]
    chained_inputs: Dict[str, str]  # original input name -> producer output name (new)
    ports: List[Port]


@dataclass
class Stitched:
    top: str  # TopModule (broken code)
    ref: str  # RefModule (correct code), answer key
    bug_lines: List[int]  # line numbers in `top` that differ from `ref`
    fragment: Tuple[int, int]  # chunk (assign/always) containing the bug, in `top`
    top_inputs: List[Port]  # `top` input ports (new names), without clk
    top_outputs: List[Port]
    has_clk: bool
    resets: Dict[str, int]  # new name -> active level
    subs: List[SubInfo]
    chains: List[Tuple[int, str, int, str]]  # (producer, output, consumer, input), original names
    downstream_outputs: List[str]  # outputs (new names) that the bug can affect
    code_lines: int  # non-blank code lines in `top`
    spec_sections: List[Tuple[int, str]] = field(default_factory=list)  # (sub index, text)


def _decl(p: Port, name: str) -> str:
    parts = [p.direction]
    if p.kind:
        parts.append(p.kind)
    if p.signed:
        parts.append("signed")
    if p.range_text:
        parts.append(p.range_text)
    parts.append(name)
    return " ".join(parts)


def _merge(rng: random.Random, seqs: List[List]) -> List:
    """Randomly merge several lists; the order inside each list stays."""
    seqs = [list(s) for s in seqs if s]
    out = []
    while seqs:
        total = sum(len(s) for s in seqs)
        r = rng.randrange(total)
        for s in seqs:
            if r < len(s):
                out.append(s.pop(0))
                break
            r -= len(s)
        seqs = [s for s in seqs if s]
    return out


def stitch(target_buggy: str, target_fixed: str, target_bug_line: int, target_problem: str,
           fillers: List[Tuple[str, str]], seed: int, chain_prob: float = 0.5) -> Stitched:
    """`fillers`: [(problem, RefModule text)]."""
    rng = random.Random(seed)
    mb, mf = parse_module(target_buggy), parse_module(target_fixed)
    if [(c.kind, c.first, c.last) for c in mb.chunks] != [(c.kind, c.first, c.last) for c in mf.chunks]:
        raise StitchError("buggy and fixed target have different structure")
    if len(mb.lines) != len(mf.lines):
        raise StitchError("buggy and fixed target have different line counts")
    bug_chunk = next((ci for ci, c in enumerate(mb.chunks) if c.first <= target_bug_line <= c.last), None)
    if bug_chunk is None:
        raise StitchError(f"bug line {target_bug_line} is not inside a module item")

    mods = [(target_problem, "target", mb, mf)] + [(p, "filler", parse_module(t), None) for p, t in fillers]

    # Neutral names, unique across the whole module.
    n_ids = sum(len(set(m[2].identifiers) | set(m[3].identifiers if m[3] else [])) for m in mods)
    pool = [f"n{k:03d}" for k in range(1, max(999, 2 * n_ids) + 1)]
    rng.shuffle(pool)
    pool_it = iter(pool)
    subs: List[SubInfo] = []
    for prob, role, m, m2 in mods:
        names = list(dict.fromkeys(m.identifiers + (m2.identifiers if m2 else [])))
        ren = {}
        for nm in names:
            is_clk = nm == "clk" and any(p.name == "clk" and p.direction == "input" for p in m.ports)
            ren[nm] = "clk" if is_clk else next(pool_it)
        subs.append(SubInfo(prob, role, ren, {}, m.ports))

    # Chaining: a consumer input is taken from an earlier producer output (DAG).
    order = list(range(len(mods)))
    rng.shuffle(order)
    pos = {s: k for k, s in enumerate(order)}
    chains = []
    for ci in order:
        for p in subs[ci].ports:
            if p.direction != "input" or p.name == "clk" or p.name in RESET_NAMES or p.width is None:
                continue
            if rng.random() >= chain_prob:
                continue
            cands = [(pi, q) for pi in order[:pos[ci]] for q in subs[pi].ports
                     if q.direction == "output" and q.width == p.width and q.signed == p.signed]
            if not cands:
                continue
            pi, q = rng.choice(cands)
            subs[ci].chained_inputs[p.name] = subs[pi].rename[q.name]
            chains.append((pi, q.name, ci, p.name))

    for s in subs:
        for orig, src in s.chained_inputs.items():
            s.rename[orig] = src

    # TopModule/RefModule header.
    has_clk = any(p.name == "clk" and p.direction == "input" for s in subs for p in s.ports)
    hdr_inputs, hdr_outputs, resets = [], [], {}
    for s in subs:
        for p in s.ports:
            if p.name == "clk" and p.direction == "input":
                continue
            if p.direction == "input" and p.name in s.chained_inputs:
                continue
            newp = Port(p.direction, p.kind, p.signed, p.range_text, s.rename[p.name])
            (hdr_inputs if p.direction == "input" else hdr_outputs).append(newp)
            if p.direction == "input" and p.name in RESET_NAMES:
                resets[newp.name] = RESET_NAMES[p.name]
    hdr = hdr_inputs + hdr_outputs
    rng.shuffle(hdr)
    if has_clk:
        hdr.insert(0, Port("input", "", False, "", "clk"))
    # Do chained inputs need a declaration? No: the name is replaced by the producer output name.

    def body_chunks(version: str):
        decls, stmts = [], []
        for si, (prob, role, m, m2) in enumerate(mods):
            mm = m2 if (role == "target" and version == "fixed") else m
            d, st = [], []
            for ci, c in enumerate(mm.chunks):
                txt = [rename_text(l, subs[si].rename) for l in mm.chunk_text(c)]
                item = (si, ci, txt)
                (d if c.kind == "decl" else st).append(item)
            decls.append(d)
            stmts.append(st)
        return decls, stmts

    # The order is shuffled ONCE and used for both versions.
    decls_b, stmts_b = body_chunks("buggy")
    decls_f, stmts_f = body_chunks("fixed")
    order_d = _merge(rng, [[(it[0], it[1]) for it in d] for d in decls_b])
    order_s = _merge(rng, [[(it[0], it[1]) for it in s] for s in stmts_b])

    def lookup(groups):
        return {(it[0], it[1]): it[2] for g in groups for it in g}

    def emit(mod_name, decls, stmts):
        lines = [f"module {mod_name} ("]
        for k, p in enumerate(hdr):
            lines.append(f"  {_decl(p, p.name)}" + ("," if k < len(hdr) - 1 else ""))
        lines.append(");")
        lines.append("")
        where = {}
        dl, sl = lookup(decls), lookup(stmts)
        for key in order_d:
            where[key] = len(lines) + 1  # the bug may be in a declaration (e.g. a parameter value)
            for t in dl[key]:
                lines.append("  " + t.strip() if t.strip() else "")
        lines.append("")
        for key in order_s:
            where[key] = len(lines) + 1
            base = min((len(t) - len(t.lstrip())) for t in sl[key] if t.strip())
            for t in sl[key]:
                lines.append(("  " + t[base:]) if t.strip() else "")
            lines.append("")
        lines.append("endmodule")
        return "\n".join(lines) + "\n", where

    top, where = emit("TopModule", decls_b, stmts_b)
    ref, where_f = emit("RefModule", decls_f, stmts_f)
    assert where == where_f
    tl, rl = top.splitlines(), ref.splitlines()
    if len(tl) != len(rl):
        raise StitchError("top and ref differ in length")
    bug_lines = [k + 1 for k, (a, b) in enumerate(zip(tl, rl)) if a.replace("TopModule", "") != b.replace("RefModule", "")]
    c = mb.chunks[bug_chunk]
    start = where[(0, bug_chunk)]
    fragment = (start, start + (c.last - c.first))
    if not bug_lines or not all(fragment[0] <= b <= fragment[1] for b in bug_lines):
        raise StitchError(f"bug lines {bug_lines} outside fragment {fragment}")

    # Outputs that can be affected: the target + every sub that (through chaining) depends on it.
    affected = {0}
    changed = True
    while changed:
        changed = False
        for pi, _q, ci, _p in chains:
            if pi in affected and ci not in affected:
                affected.add(ci)
                changed = True
    downstream = [subs[si].rename[p.name] for si in sorted(affected) for p in subs[si].ports if p.direction == "output"]

    code_lines = sum(1 for l in tl if l.strip())
    return Stitched(
        top=top, ref=ref, bug_lines=bug_lines, fragment=fragment,
        top_inputs=[p for p in hdr if p.direction == "input" and p.name != "clk"],
        top_outputs=[p for p in hdr if p.direction == "output"],
        has_clk=has_clk, resets=resets, subs=subs, chains=chains,
        downstream_outputs=downstream, code_lines=code_lines,
    )


# ---------------------------------------------------------------------------
# Combined spec
# ---------------------------------------------------------------------------

_INTRO = re.compile(r"I would like you to implement a module named TopModule with the following\s+interface\.", re.S)

SPEC_HEADER = (
    "TopModule is one flat module that implements {n} independent functions, all described below.\n"
    "Each description was written as if the function were its own module, using its own port names.\n"
    "The table under each function maps those names to the signal names used in TopModule.\n"
    "Some function inputs are not top-level ports: they are driven internally by an output of another function.\n"
    "Internal signal names are arbitrary. All sequential logic shares the single clock `clk`.\n"
)


def build_spec(st: Stitched, prompts: Dict[str, str], seed: int) -> str:
    rng = random.Random(seed + 1)
    idx = list(range(len(st.subs)))
    rng.shuffle(idx)
    out = [SPEC_HEADER.format(n=len(st.subs))]
    producer_of = {}
    for pi, q, ci, p in st.chains:
        producer_of[(ci, p)] = (pi, q)
    for k, si in enumerate(idx, 1):
        s = st.subs[si]
        text = _INTRO.sub("This function has the following interface.", prompts[s.problem].strip())
        rows = []
        for p in s.ports:
            if p.name == "clk" and p.direction == "input":
                rows.append(f"  - {p.name} -> clk (shared clock)")
            elif (si, p.name) in producer_of:
                rows.append(f"  - {p.name} -> {s.rename[p.name]} (driven internally by another function's output)")
            else:
                rows.append(f"  - {p.name} -> {s.rename[p.name]} (top-level {p.direction})")
        out.append(f"## Function {k}\n\nSignal names in TopModule:\n" + "\n".join(rows) + "\n\n" + text + "\n")
    return "\n".join(out)
