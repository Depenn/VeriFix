"""Pembagian kode Verilog menjadi statement, untuk analisis fase 8 (Rencana.md, K4).

Hanya dipakai saat analisis, tidak pernah oleh pipeline, dan tidak mengubah keluaran
Agent A. Pertanyaannya: kalau baris bug tidak ada di top-10, apakah Agent A tetap
menunjuk statement yang benar? Contoh Prob069: baris 9-12 adalah satu `assign`.

Pembagian ini berbasis token, bukan parser penuh. Batas statement: `;` di luar kurung,
kurung penutup header (`if (...)`, `case (...)`, `for (...)`, `always @(...)`), dan kata
kunci blok (`begin`, `end`, `else`, ...). Isi `if` tanpa `begin` dihitung statement sendiri.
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
    """Komentar dan string jadi spasi; baris baru dipertahankan supaya nomor baris tetap."""
    def blank(m: re.Match) -> str:
        return re.sub(r"[^\n]", " ", m.group(0))
    return re.sub(r'/\*.*?\*/|//[^\n]*|"(?:\\.|[^"\\\n])*"', blank, code, flags=re.S)


def statement_spans(code: str) -> List[Tuple[int, int]]:
    """Daftar (baris awal, baris akhir) tiap statement, berurutan, 1-based."""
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
    """Semua baris dari statement yang menyentuh `line`; berisi `line` itu sendiri."""
    out = {line}
    for lo, hi in statement_spans(code):
        if lo <= line <= hi:
            out.update(range(lo, hi + 1))
    return out


def statement_pointed(code: str, bug_line: int, suspects: List[int]) -> bool:
    """Ada baris curiga di statement yang sama dengan baris bug?"""
    lines = same_statement_lines(code, bug_line)
    return any(s in lines for s in suspects)
