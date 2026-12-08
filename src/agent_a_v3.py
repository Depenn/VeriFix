"""Agent A v3: localization based on simulation evidence (Blueprint v3 §4.2).

Input is ONLY two things: the module code and the testbench simulation log (the
same one Agent C sees). There is no answer key, operator, or Tier X metadata
(enforced by `tests/test_agent_a_v3.py`).

Steps:
1. Split the module into fragments (one `assign`, one `always`/`initial` block, or
   one declaration) with the `tools/stitch.py` parser.
2. Dependency graph: fragment F depends on G if F reads a signal written by G.
   Writes = identifiers on the left of the FIRST assignment operator in each
   statement (a later `<=` in the same statement is a comparison).
3. Backward cone for each output; failing/passing outputs are read from the
   `Hint:` lines in the log.
4. Candidates = intersection of the cones of all failing outputs (with one bug,
   the bug fragment must be in all those cones). Empty intersection -> union.
5. Fixed score, weights tuned only on the dev split:
   A1 Ochiai (output = "test"), A2 distance to the failing output, A4 lint.
   Layer A3 (time, requires internal signals) was not built.

The A4 lint rules were fixed on 25 Nov BEFORE looking at the per-operator results:
  L1 blocking assignment `=` in a clocked block;
  L2 nonblocking `<=` in a combinational block;
  L3 explicit sensitivity list without an edge that does not list every signal read;
  L4 duplicate `case` label in one block.
Three of them resemble v1 operator fingerprints (`nonblocking_to_blocking`,
`sens_drop`, `case_value`), so results are always also reported WITHOUT A4.
"""

from __future__ import annotations

import math
import re
from collections import deque
from dataclasses import dataclass, field
from typing import Dict, List, Optional, Sequence, Set, Tuple

from tools.stitch import KEYWORDS, Module, parse_module, tokens

ASSIGN_OPS = {"=", "<=", "+=", "-=", "^=", "|=", "&="}
LHS_STOP_KW = KEYWORDS
HINT_FAIL = re.compile(r"Hint: Output '([^']+)' has (\d+) mismatches")
HINT_OK = re.compile(r"Hint: Output '([^']+)' has no mismatches")

DEFAULT_WEIGHTS = {"ochiai": 1.0, "distance": 1.0, "lint": 1.0}


@dataclass
class Fragment:
    index: int
    first: int
    last: int
    kind: str
    writes: Set[str]
    reads: Set[str]
    lint: List[str] = field(default_factory=list)
    score: float = 0.0
    parts: Dict[str, float] = field(default_factory=dict)
    candidate: bool = True
    distance: Optional[int] = None

    @property
    def lines(self) -> int:
        return self.last - self.first + 1


# ---------------------------------------------------------------------------
# Reads/writes per fragment
# ---------------------------------------------------------------------------


def _rw_stmt(toks) -> Tuple[Set[str], Set[str]]:
    """Writes and reads of one statement fragment."""
    writes, lhs_pos = set(), set()
    depth = 0
    seen_op = False
    for k, (kind, t, _ln) in enumerate(toks):
        if t in "([{":
            depth += 1
        elif t in ")]}":
            depth -= 1
        elif t == ";" and depth == 0:
            seen_op = False
        elif t in ("begin", "end", "else") and depth == 0:
            seen_op = False
        elif t in ASSIGN_OPS and depth == 0 and not seen_op:
            seen_op = True
            # Walk back from the operator. Identifiers inside [..] are indices
            # (read); outside [..] (including inside a {..} concat) are written.
            j, bdepth, cdepth = k - 1, 0, 0
            while j >= 0:
                kj, tj, _ = toks[j]
                if tj == "]":
                    bdepth += 1
                elif tj == "[":
                    bdepth -= 1
                    if bdepth < 0:
                        break
                elif tj == "}":
                    cdepth += 1
                elif tj == "{":
                    cdepth -= 1
                    if cdepth < 0:
                        break
                elif bdepth == 0 and (tj in (";", ")", ":") or (kj == "id" and tj in KEYWORDS)):
                    break
                elif kj == "id" and bdepth == 0:
                    writes.add(tj)
                    lhs_pos.add(j)
                j -= 1
    reads = {t for k, (kind, t, _) in enumerate(toks) if kind == "id" and t not in KEYWORDS and k not in lhs_pos}
    return writes, reads


def _rw_decl(toks) -> Tuple[Set[str], Set[str]]:
    """Declaration: declared names are written; the initializer is read.

    `wire [3:0] enable = {q[11:0]==..., ...};` is a continuous assignment:
    `enable` depends on `q` (Prob068, Prob156: without this the bug fragment
    disappears from the cone). Items are comma-separated at depth 0
    (`parameter A=0, B=1;`). Identifiers in [..] on the name side (width) count
    as reads.
    """
    items, cur, depth = [], [], 0
    for tk in toks:
        t = tk[1]
        if t in "([{":
            depth += 1
        elif t in ")]}":
            depth -= 1
        if t in (",", ";") and depth == 0:
            items.append(cur)
            cur = []
        else:
            cur.append(tk)
    if cur:
        items.append(cur)
    writes, reads = set(), set()
    for it in items:
        eq = next((k for k, tk in enumerate(it) if tk[1] == "=" and sum(1 for x in it[:k] if x[1] in "([{") == sum(1 for x in it[:k] if x[1] in ")]}")), None)
        lhs, rhs = (it, []) if eq is None else (it[:eq], it[eq + 1:])
        sq = 0
        for kind, t, _ in lhs:
            if t == "[":
                sq += 1
            elif t == "]":
                sq -= 1
            elif kind == "id" and t not in KEYWORDS:
                (reads if sq > 0 else writes).add(t)
        reads |= {t for kind, t, _ in rhs if kind == "id" and t not in KEYWORDS}
    return writes, reads


_EDGE = re.compile(r"\b(posedge|negedge)\b")


def _lint(text: str, toks, writes: Set[str], reads: Set[str]) -> List[str]:
    out = []
    head = text.split("\n", 1)[0]
    words = [t for _k, t, _ in toks]
    if not words or words[0] not in ("always", "always_ff", "always_comb", "always_latch"):
        return out
    clocked = bool(_EDGE.search(head)) or words[0] == "always_ff"
    comb = not clocked
    depth, seen_op = 0, False
    blocking = nonblocking = False
    for t in words:
        if t in "([{":
            depth += 1
        elif t in ")]}":
            depth -= 1
        elif t in (";", "begin", "end", "else") and depth == 0:
            seen_op = False
        elif t in ASSIGN_OPS and depth == 0 and not seen_op:
            seen_op = True
            if t == "<=":
                nonblocking = True
            else:
                blocking = True
    if clocked and blocking:
        out.append("L1 blocking assignment in clocked block")
    if comb and nonblocking:
        out.append("L2 nonblocking assignment in combinational block")
    m = re.match(r"\s*always\s*@\s*\(([^)]*)\)", text)
    if m and comb and "*" not in m.group(1):
        listed = {w for w in re.findall(r"[A-Za-z_]\w*", m.group(1)) if w not in KEYWORDS}
        if (reads - writes - listed) - {w for w in reads if w.isupper()}:
            out.append("L3 incomplete sensitivity list")
    for cm in re.finditer(r"\bcase[zx]?\s*\((.*?)\bendcase\b", text, re.S):
        labels = re.findall(r"^\s*([^:\n;]+?)\s*:(?!=)", cm.group(1).split(")", 1)[-1], re.M)
        labels = [l.strip() for l in labels if l.strip() and l.strip() != "default"]
        if len(labels) != len(set(labels)):
            out.append("L4 duplicate case label")
            break
    return out


def fragments(code: str) -> Tuple[Module, List[Fragment]]:
    m = parse_module(code)
    frs = []
    for i, c in enumerate(m.chunks):
        text = "\n".join(m.chunk_text(c))
        tk = tokens(text)
        w, r = (_rw_decl(tk) if c.kind == "decl" else _rw_stmt(tk))
        fr = Fragment(i, c.first, c.last, c.kind, w, r)
        if c.kind == "stmt":
            fr.lint = _lint(text, tk, w, r)
        frs.append(fr)
    return m, frs


# ---------------------------------------------------------------------------
# Evidence from the log
# ---------------------------------------------------------------------------


def outputs_from_log(sim_log: str, output_ports: Sequence[str]) -> Tuple[List[str], List[str]]:
    """(failing outputs, passing outputs). Failing = a
    `Hint: Output 'x' has N mismatches` line in the FULL log (not the truncated
    `trace_lines[:10]`). Passing = the other output ports, because the Tier X
    testbench only prints failing outputs."""
    failing = list(dict.fromkeys(name for name, _n in HINT_FAIL.findall(sim_log)))
    passing = [o for o in output_ports if o not in failing]
    return failing, passing


# ---------------------------------------------------------------------------
# Cones and score
# ---------------------------------------------------------------------------


def _writers(frs: List[Fragment]) -> Dict[str, List[int]]:
    w: Dict[str, List[int]] = {}
    for f in frs:
        for s in f.writes:
            w.setdefault(s, []).append(f.index)
    return w


def cone(frs: List[Fragment], output: str, writers=None) -> Dict[int, int]:
    """{fragment index: distance} in the backward cone of `output` (direct writer = 0)."""
    writers = writers or _writers(frs)
    dist: Dict[int, int] = {}
    q = deque((i, 0) for i in writers.get(output, []))
    while q:
        i, d = q.popleft()
        if i in dist:
            continue
        dist[i] = d
        for s in frs[i].reads:
            for j in writers.get(s, []):
                if j not in dist:
                    q.append((j, d + 1))
    return dist


def localize_v3(code: str, sim_log: str, weights: Optional[Dict[str, float]] = None,
                use_intersection: bool = True) -> List[Fragment]:
    """Fragments sorted from most suspicious. Candidates first, then the rest."""
    weights = {**DEFAULT_WEIGHTS, **(weights or {})}
    m, frs = fragments(code)
    outs = [p.name for p in m.ports if p.direction == "output"]
    failing, passing = outputs_from_log(sim_log, outs)
    writers = _writers(frs)
    cones_f = {o: cone(frs, o, writers) for o in failing}
    cones_p = {o: cone(frs, o, writers) for o in passing}
    if failing:
        inter = set.intersection(*(set(c) for c in cones_f.values()))
        union = set().union(*(set(c) for c in cones_f.values()))
        cand = inter if (use_intersection and inter) else union
    else:
        cand = set(range(len(frs)))
    F = len(failing)
    for f in frs:
        nf = sum(1 for c in cones_f.values() if f.index in c)
        np_ = sum(1 for c in cones_p.values() if f.index in c)
        och = nf / math.sqrt(F * (nf + np_)) if F and (nf + np_) else 0.0
        ds = [c[f.index] for c in cones_f.values() if f.index in c]
        f.distance = min(ds) if ds else None
        dist = 1.0 / (1 + min(ds)) if ds else 0.0
        lint = 1.0 if f.lint else 0.0
        f.parts = {"ochiai": och, "distance": dist, "lint": lint}
        f.score = sum(weights[k] * v for k, v in f.parts.items())
        f.candidate = f.index in cand
    return sorted(frs, key=lambda f: (not f.candidate, -f.score, f.first))


# ---------------------------------------------------------------------------
# Ranking with ties (used by evaluation)
# ---------------------------------------------------------------------------


def expected_rank(ranked: List[Fragment], target_index: int) -> Tuple[float, int, int]:
    """(expected rank, number above it, number of ties including the target).

    Fragments with the same (candidate, score) are tied; the order within a tie
    is random.
    """
    tgt = next(f for f in ranked if f.index == target_index)
    key = lambda f: (f.candidate, round(f.score, 9))  # noqa: E731
    above = sum(1 for f in ranked if (f.candidate, round(f.score, 9)) != key(tgt) and
                ((f.candidate and not tgt.candidate) or (f.candidate == tgt.candidate and f.score > tgt.score)))
    ties = sum(1 for f in ranked if key(f) == key(tgt))
    return above + (ties + 1) / 2, above, ties


def p_topk(above: int, ties: int, k: int) -> float:
    """Probability the target is in the top-k if tied order is random."""
    if above >= k:
        return 0.0
    slots = k - above
    return min(1.0, slots / ties)
