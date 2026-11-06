"""Agent A - The Localizer.

Menunjuk baris yang mencurigakan mengandung bug, **tanpa AI**. Aturan
berbasis regex + pelacakan blok `begin`/`end` (bukan AST, tanpa pyverilog).

Keluaran: daftar `Suspect` dengan nomor baris, aturan, dan skor
kepercayaan. Diurutkan dari yang paling mencurigakan. Semakin spesifik
sebuah pola (mis. label case duplikat), semakin tinggi skornya, supaya
pola generik (mis. "ini baris assign") tidak membanjiri peringkat atas.

Kalibrasi skor mengikuti temuan di dataset `data/injected/` versi 460
pasangan (Prob001-Prob127 = split **dev**):
  - `if (!...)`            -> 62/62 bug `if_negate`
  - label case duplikat    -> 63/106 bug `case_value`
  - literal biner dipotong -> 12/12 bug `width_truncate`

ATURAN DIBEKUKAN (2 Nov 2026). Prob128-Prob156 adalah split **heldout**
untuk mengukur akurasi secara jujur (`eval/localizer_eval.py`). Jangan
menambah/menyetel aturan dengan melihat hasil heldout; kalau aturan diubah,
laporkan bahwa angka heldout lama tidak berlaku lagi.
"""

from __future__ import annotations

import re
from collections import Counter
from dataclasses import dataclass
from pathlib import Path
from typing import List, Optional

# --------------------------------------------------------------------------
# Skor kepercayaan per aturan (makin spesifik -> makin tinggi)
# --------------------------------------------------------------------------

CONF = {
    "A5dup": 0.99,   # label case duplikat dalam satu blok case
    "WIDTH": 0.97,   # literal biner lebih pendek dari lebar yang dideklarasikan
    "A2": 0.96,      # nonblocking '<=' di always kombinasional
    "IFNEG": 0.95,   # kondisi if dinegasi: if (!...)
    "A1": 0.94,      # blocking '=' di always ber-clk (posedge/negedge)
    "SENS1": 0.93,   # always @(satu_sinyal) - sensitivitas mencurigakan
    "NEG_RHS": 0.91, # assign ... = ~(...)
    "A5v": 0.90,     # nilai label case
    "A1e": 0.89,     # header always ber-edge
    "INITv": 0.88,   # nilai assignment di blok initial
    "CMP": 0.80,     # operator perbandingan
    "A4": 0.78,      # if memakai bitwise '&'
    "SENS": 0.75,    # sensitivitas multi-sinyal tanpa '*'
    "ASSIGN": 0.70,  # baris assign (generik)
    "A2s": 0.60,     # header always @(*) (generik)
    "A5": 0.50,      # header case (generik)
    "IF": 0.50,      # baris if (generik)
    "EXPR": 0.48,    # assignment dengan operator (generik)
    "INIT": 0.40,    # blok initial (generik)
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
# Pencocokan pola
# --------------------------------------------------------------------------

CASE_ITEM = re.compile(r"^\s*(\d+'[hHdDbB][0-9a-fA-FxXzZ_]+|\d+)\s*:")
CASE_HDR = re.compile(r"\bcase[zx]?\b\s*\(")
SIZED_BIN = re.compile(r"(\d+)'[bB]([01xXzZ]+)")
SENS_SINGLE = re.compile(r"always\s*@\s*\(\s*([A-Za-z_]\w*)\s*\)")
CMP_OP = re.compile(r"(?<![<>=!])(==|!=|<=|>=|<|>)(?![=])")
_ASSIGN_LHS = re.compile(r"^\s*[\w$]+\s*(?:\[[^\]]*\]\s*)?(?:,.*)?$")
_ALWAYS_HDR = re.compile(r"\b(?:always|always_ff|always_latch|always_comb)\b")


def _parse_int_token(tok: str) -> Optional[int]:
    """Nilai integer dari token case (`4'h1`, `3'd2`, `5`), None kalau x/z."""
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
    """Baris -> token untuk label case yang nilainya muncul >1 kali.

    Cukup dalam satu blok case yang sama. Dipakai karena mutasi `case_value`
    sering menghasilkan label duplikat (mis. `4'h3` -> `4'h2` padahal `4'h2`
    sudah ada).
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
    """Macam blok always yang memuat baris index `i`: 'posedge'|'comb'|'seq'|None.

    Berbasis stack `begin`/`end` supaya benar untuk blok bertingkat.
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
    """True kalau baris memuat operator perbandingan (bukan assignment <= / >=)."""
    for m in CMP_OP.finditer(line):
        tok = m.group(1)
        if tok in ("<=", ">=") and _ASSIGN_LHS.fullmatch(line[: m.start()]):
            continue  # ini assignment nonblocking/blocking, bukan perbandingan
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
        """Daftar baris curiga, maksimal `topk`, urut dari skor tertinggi.

        `unique_lines=True` (default): satu baris hanya muncul sekali, memakai
        aturan dengan skor tertinggi; aturan lain yang juga cocok dicatat di
        `reason`. Sebelum 5 Nov 2026 satu baris bisa memakan 2-3 slot (mis.
        NEG_RHS + ASSIGN untuk baris yang sama), sehingga "top-10" berisi
        kurang dari 10 baris berbeda. Ini perbaikan format keluaran, bukan
        perubahan aturan/skor. `unique_lines=False` hanya untuk evaluasi
        varian "tanpa aturan khusus-operator" (eval/localizer_eval.py).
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

            # --- label case duplikat (paling kuat) -------------------------
            if i in dup:
                add(i, "A5dup", f"label case duplikat: {dup[i]}", s)

            # --- literal biner dipotong ------------------------------------
            for m in SIZED_BIN.finditer(l):
                width, digits = int(m.group(1)), m.group(2)
                if width > 1 and len(digits) == width - 1:
                    add(i, "WIDTH", f"literal {m.group(0)} hanya {len(digits)} bit (lebar {width})", s)
                    break

            # --- konteks blok always ---------------------------------------
            if _ALWAYS_HDR.search(s):
                if re.search(r"\bposedge\b|\bnegedge\b", l):
                    add(i, "A1e", "blok always ber-edge (posedge/negedge)", s)
                elif re.search(r"@\s*\(\s*\*\s*\)", l) or re.search(r"@\s*\*\s*$", l) or "always_comb" in low:
                    add(i, "A2s", "blok always @(*) kombinasional", s)
                else:
                    sm = SENS_SINGLE.search(l)
                    if sm:
                        add(i, "SENS1", f"always @({sm.group(1)}) - mungkin harus @(*)", s)
                    elif "@" in l:
                        add(i, "SENS", "sensitivitas multi-sinyal tanpa '*'", s)

            # --- assignment di dalam blok ----------------------------------
            kind = _block_kind(lines, i - 1)
            if kind == "posedge":
                if re.match(r"^\s*(?:[\w$]+\s*(?:\[[^\]]*\]\s*)?|\{[^{}]*\}\s*)=(?!=)", l) and "assign" not in l:
                    add(i, "A1", "blocking '=' di blok always ber-clk", s)
            elif kind == "comb":
                if re.search(r"<=(?!=)", l) and "assign" not in l:
                    add(i, "A2", "nonblocking '<=' di blok always kombinasional", s)

            # --- kondisi if -------------------------------------------------
            if re.search(r"\bif\s*\(\s*!", l):
                add(i, "IFNEG", "kondisi if dinegasi (if (!...))", s)
            if re.search(r"\bif\b", l) and "&" in l and "&&" not in l:
                add(i, "A4", "kondisi if memakai bitwise '&'", s)
            if re.search(r"\bif\b", l):
                add(i, "IF", "baris if", s)

            # --- assign -----------------------------------------------------
            if re.match(r"^\s*assign\b", l):
                if re.search(r"=\s*~", l):
                    add(i, "NEG_RHS", "assign dengan RHS dinegasi (~...)", s)
                add(i, "ASSIGN", "baris assign", s)

            # --- perbandingan ----------------------------------------------
            if _is_comparison(l):
                add(i, "CMP", "operator perbandingan", s)

            # --- assignment dengan operator (generik) ----------------------
            if (
                re.search(r"[+\-*/&|^]", l)
                and "=" in l
                and "assign" not in l
                and not re.search(r"\bif\b", l)
                and not re.search(r"\bcase\b", l)
            ):
                add(i, "EXPR", "assignment dengan operator", s)

            # --- case / initial --------------------------------------------
            if re.search(r"\bcase[zx]?\b", l):
                add(i, "A5", "pernyataan case", s)
            if CASE_ITEM.match(l):
                add(i, "A5v", "nilai label case", s)
            if re.search(r"\binitial\b", l):
                add(i, "INIT", "blok initial", s)
                # Bentuk satu baris: `initial Q = 1;`
                if re.search(r"\binitial\b[^=;]*=(?!=)", l):
                    add(i, "INITv", "nilai assignment di blok initial", s)
                else:
                    # Bentuk dua baris: `initial` lalu `Q = 1;` di baris berikut.
                    for j in range(i, min(len(lines), i + 2)):
                        ll = lines[j] if j < len(lines) else ""
                        if "=" in ll and "initial" not in ll:
                            add(j + 1, "INITv", "nilai assignment di blok initial", ll.strip())
                            break

        # dedup: ambil skor tertinggi per (baris, aturan)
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
        """Daftar untuk eskalasi: semua baris yang cocok aturan, lalu sisa baris kode.

        Dipakai Orchestrator setelah satu ronde Agent B gagal. Agent A
        deterministik, jadi mengulang `localize_text` pada kode yang sama akan
        menghasilkan daftar yang sama; yang bisa dilakukan hanya memperlebar.
        Aturan dan skor tidak berubah, jadi ini tidak melanggar pembekuan.
        """
        ranked = Localizer(topk=len(text.splitlines()) * 20 + 1).localize_text(text)
        seen = {s.line for s in ranked}
        rest = [
            Suspect(line=n, reason="baris kode lain (eskalasi)", confidence=0.1, rule="WIDE")
            for n in body_code_lines(text)
            if n not in seen
        ]
        return ranked + rest


_NON_CODE_LINE = re.compile(r"^\s*(//.*)?$|^\s*(end|endcase|endmodule|begin|else)\b\s*(//.*)?$")


def body_code_lines(text: str) -> List[int]:
    """Nomor baris kode di badan modul (setelah daftar port)."""
    lines = text.splitlines()
    start = 0
    for i, l in enumerate(lines):
        if re.search(r"\)\s*;", l):
            start = i + 1
            break
    return [i + 1 for i in range(start, len(lines)) if not _NON_CODE_LINE.match(lines[i])]


def unique_by_line(ranked: List[Suspect]) -> List[Suspect]:
    """Pertahankan entri pertama (skor tertinggi) per baris, urutan tetap."""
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
            s = Suspect(line=s.line, signal=s.signal, reason=f"{s.reason} (juga cocok: {', '.join(extra[ln])})",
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
