"""Operator mutasi Tier O (Blueprint v3 §5.3; F5, ditulis 26 Nov 2026).

Ditulis SETELAH Agent A v3 dibekukan (`50072b9`) dan Agent B + orchestrator dibekukan
(`2034914`), oleh sesi yang tidak mengubah keduanya. Operator ini ditulis sebelum ada
angka apa pun tentang Tier O (Top-1 Agent A, lolos/gagal model): tidak disetel ulang
setelah melihat hasil.

Registri ini TERPISAH dari `src/inject.py::OPERATORS`, supaya dataset 737 pasangan
lama tidak berubah. Sama seperti operator lama: satu mutasi = satu baris diubah,
jumlah baris tetap, dan pasangan hanya disimpan kalau kode rusak dikompilasi tapi
GAGAL di testbench (`tools/build_tier_o.py`).

Enam operator (keputusan user 26 Nov; `assign_drop` tidak dipakai karena mengubah
jumlah baris sehingga fragmen K4 dan "menyentuh baris bug" ambigu):

  var_swap           sinyal di ruas kanan diganti sinyal lain yang lebarnya sama
  const_off_by_one   satu konstanta numerik +1 (atau -1 kalau tidak muat)
  branch_swap        cabang ternary tertukar: `c ? a : b` -> `c ? b : a`
  reset_value        nilai yang di-assign saat reset diubah
  bit_index_shift    indeks bit konstan bergeser satu: `x[3]` -> `x[4]`
  state_target_swap  tujuan transisi FSM diganti state lain

Setiap operator deterministik: per baris paling banyak satu mutasi, pilihan pertama
dari kiri, pengganti dipilih menurut urutan tetap (alfabet / urutan deklarasi).
"""

from __future__ import annotations

import re
from typing import Callable, Dict, List, Optional, Tuple

from src.inject import Mutation, _keep

RESET_SIGNALS = ("reset", "areset", "rst", "ar", "resetn", "aresetn", "rst_n", "reset_n")
_KW = frozenset("""
module endmodule input output inout wire reg logic integer int bit signed unsigned parameter
localparam assign always always_comb always_ff always_latch initial posedge negedge or and not
begin end if else case casez casex endcase default for while repeat forever function endfunction
task endtask typedef enum struct packed genvar generate endgenerate unique priority
""".split())
_ID = re.compile(r"(?<![\w$'])([A-Za-z_][A-Za-z0-9_$]*)")
_NUM = re.compile(r"(?<![\w$])(\d+)?\s*'\s*([sS]?)([bBoOdDhH])\s*([0-9a-fA-F_]+)|(?<![\w$'.])(\d+)(?![\w.'])")
_DECL = re.compile(r"^\s*(?:\(\s*)?(input|output|inout|wire|reg|logic|integer)\b(.*)$")


# --------------------------------------------------------------------------
# Analisis ringan modul
# --------------------------------------------------------------------------

def _strip_comment(line: str) -> str:
    return line.split("//", 1)[0]


def declarations(lines: List[str]) -> Dict[str, Tuple[int, int]]:
    """nama -> (msb, lsb) untuk port dan sinyal dengan rentang konstan (lebar 1 = (0, 0))."""
    out: Dict[str, Tuple[int, int]] = {}
    for raw in lines:
        m = _DECL.match(_strip_comment(raw))
        if not m:
            continue
        kind, rest = m.group(1), m.group(2)
        rest = re.sub(r"^\s*(?:wire|reg|logic|signed|unsigned)\b", "", rest).strip()
        rest = re.sub(r"^\s*(?:signed|unsigned)\b", "", rest).strip()
        rng = re.match(r"^\[\s*(\d+)\s*:\s*(\d+)\s*\]", rest)
        if rng:
            msb, lsb = int(rng.group(1)), int(rng.group(2))
            rest = rest[rng.end():]
        elif rest.startswith("["):
            continue  # rentang tidak konstan
        else:
            msb = lsb = 0
            if kind == "integer":
                msb = 31
        rest = rest.split("=")[0] if kind not in ("input", "output", "inout") else rest
        for name in re.findall(r"([A-Za-z_]\w*)\s*(?:\[[^\]]*\])?\s*(?:[,;)]|$)", rest):
            if name not in _KW:
                out.setdefault(name, (msb, lsb))
    return out


def parameter_groups(text: str) -> List[List[str]]:
    """Nama parameter/localparam per pernyataan, urut deklarasi."""
    groups = []
    for m in re.finditer(r"\b(?:parameter|localparam)\b([^;]*);", re.sub(r"//[^\n]*", "", text)):
        names = re.findall(r"([A-Za-z_]\w*)\s*=", m.group(1))
        if names:
            groups.append(names)
    return groups


def _width(d: Tuple[int, int]) -> int:
    return abs(d[0] - d[1]) + 1


def _assign_split(line: str) -> Optional[Tuple[int, int]]:
    """(awal RHS, akhir RHS) untuk baris berisi assignment, atau None.

    Operator `=` / `<=` dicari di kedalaman kurung 0 (di dalam kurung = perbandingan).
    """
    code = _strip_comment(line)
    s = code.strip()
    if not s or s.startswith(("for", "input", "output", "wire", "reg", "logic", "parameter", "localparam", "integer", "module")):
        return None
    depth, i, n = 0, 0, len(code)
    while i < n:
        ch = code[i]
        if ch in "([{":
            depth += 1
        elif ch in ")]}":
            depth -= 1
        elif depth == 0 and ch in "<=" and code[i:i + 2] in ("<=",) and code[i:i + 3] != "<==":
            prev = code[i - 1] if i else " "
            if prev not in "<>=!":
                return i + 2, _rhs_end(code, i + 2)
            i += 2
            continue
        elif depth == 0 and ch == "=":
            prev, nxt = (code[i - 1] if i else " "), (code[i + 1] if i + 1 < n else " ")
            if prev not in "<>=!" and nxt != "=":
                return i + 1, _rhs_end(code, i + 1)
        i += 1
    return None


def _rhs_end(code: str, start: int) -> int:
    depth = 0
    for k in range(start, len(code)):
        ch = code[k]
        if ch in "([{":
            depth += 1
        elif ch in ")]}":
            depth -= 1
        elif ch == ";" and depth == 0:
            return k
    return len(code.rstrip())


def _is_reset_line(lines: List[str], i: int) -> bool:
    """Assignment di cabang reset: `if (reset) q <= ..;` atau baris sesudah `if (reset)`."""
    pat = re.compile(r"\bif\s*\(\s*!?\s*(%s)\s*\)" % "|".join(RESET_SIGNALS))
    cur = _strip_comment(lines[i])
    if pat.search(cur):
        m = pat.search(cur)
        return _assign_split(cur[m.end():]) is not None
    k = i - 1
    while k >= 0 and not _strip_comment(lines[k]).strip():
        k -= 1
    if k < 0:
        return False
    prev = _strip_comment(lines[k]).strip()
    m = pat.search(prev)
    return bool(m) and prev[m.end():].strip() in ("", "begin")


def _mask_brackets(s: str) -> str:
    """Ganti isi [...] dengan spasi (indeks/rentang bukan sasaran konstanta)."""
    out, depth = [], 0
    for ch in s:
        if ch == "[":
            depth += 1
            out.append(ch)
        elif ch == "]":
            depth -= 1
            out.append(ch)
        else:
            out.append(" " if depth > 0 else ch)
    return "".join(out)


# --------------------------------------------------------------------------
# Operator
# --------------------------------------------------------------------------

def op_var_swap(lines: List[str], i: int) -> Optional[Tuple[str, str]]:
    sp = _assign_split(lines[i])
    if not sp:
        return None
    decl = declarations(lines)
    params = {n for g in parameter_groups("\n".join(lines)) for n in g}
    line = lines[i]
    a, b = sp
    lhs = {x for x in _ID.findall(_strip_comment(line)[:a]) if x in decl}
    banned = set(RESET_SIGNALS) | {"clk"} | params | lhs
    for m in _ID.finditer(line, a, b):
        name = m.group(1)
        if name in _KW or name in banned or name not in decl:
            continue
        w = _width(decl[name])
        # pengganti: bukan clk/reset/parameter/LHS baris ini, lebar sama, urut alfabet
        others = sorted(n for n, d in decl.items() if n != name and n not in banned and _width(d) == w)
        if not others:
            continue
        new = line[:m.start()] + others[0] + line[m.end():]
        return new, f"`{name}` -> `{others[0]}`"
    return None


def _bump_literal(tok_match: re.Match) -> Optional[str]:
    size, sign, base, digits, plain = tok_match.groups()
    if plain is not None:
        v = int(plain)
        return str(v + 1)
    digits_clean = digits.replace("_", "")
    radix = {"b": 2, "o": 8, "d": 10, "h": 16}[base.lower()]
    try:
        v = int(digits_clean, radix)
    except ValueError:
        return None
    width = int(size) if size else None
    nv = v + 1
    if width is not None and nv >= 2 ** width:
        nv = v - 1
    if nv < 0:
        return None
    if radix == 10:
        body = str(nv)
    else:
        body = format(nv, {2: "b", 8: "o", 16: "x"}[radix])
        if len(body) < len(digits_clean):
            body = body.rjust(len(digits_clean), "0")
        if digits_clean.isupper():
            body = body.upper()
    return f"{size or ''}'{sign}{base}{body}"


def op_const_off_by_one(lines: List[str], i: int) -> Optional[Tuple[str, str]]:
    line = lines[i]
    code = _strip_comment(line)
    s = code.strip()
    if not s or re.match(r"^(input|output|inout|wire|reg|logic|integer|parameter|localparam|module|for)\b", s):
        return None
    if "#" in code or "$" in code:
        return None
    start = 0
    lab = re.match(r"^\s*([\w']+(?:\s*,\s*[\w']+)*)\s*:(?!:)", code)
    if lab and "?" not in code[:lab.end()]:
        start = lab.end()  # label case bukan sasaran (itu operator lama case_value)
    masked = _mask_brackets(code)
    for m in _NUM.finditer(masked, start):
        nxt = masked[m.end():].lstrip()
        if nxt.startswith("{"):
            continue  # jumlah replikasi
        new_tok = _bump_literal(m)
        if new_tok is None:
            continue
        old_tok = line[m.start():m.end()]
        return line[:m.start()] + new_tok + line[m.end():], f"`{old_tok.strip()}` -> `{new_tok}`"
    return None


def _ternary_parts(code: str, q: int) -> Optional[Tuple[int, int, int]]:
    """Untuk `?` di posisi q: (posisi `:`, awal else, akhir else)."""
    depth, nest, colon = 0, 0, None
    for k in range(q + 1, len(code)):
        ch = code[k]
        if ch in "([{":
            depth += 1
        elif ch in ")]}":
            if depth == 0:
                return None
            depth -= 1
        elif ch == "?" and depth == 0:
            nest += 1
        elif ch == ":" and depth == 0:
            if nest == 0:
                colon = k
                break
            nest -= 1
    if colon is None:
        return None
    depth = 0
    for k in range(colon + 1, len(code)):
        ch = code[k]
        if ch in "([{":
            depth += 1
        elif ch in ")]}":
            if depth == 0:
                return colon, colon + 1, k
            depth -= 1
        elif ch in ";," and depth == 0:
            return colon, colon + 1, k
    return colon, colon + 1, len(code.rstrip())


def op_branch_swap(lines: List[str], i: int) -> Optional[Tuple[str, str]]:
    line = lines[i]
    code = _strip_comment(line)
    q = code.find("?")
    if q < 0:
        return None
    parts = _ternary_parts(code, q)
    if not parts:
        return None
    colon, es, ee = parts
    t, e = code[q + 1:colon], code[es:ee]
    if t.strip() == e.strip() or not t.strip() or not e.strip():
        return None
    new_code = code[:q + 1] + " " + e.strip() + " :" + " " + t.strip() + ("" if ee >= len(code) or code[ee] in ";,)]}" else " ") + code[ee:]
    new = new_code + line[len(code):]
    return new, f"cabang ternary tertukar: `{t.strip()}` <-> `{e.strip()}`"


def op_reset_value(lines: List[str], i: int) -> Optional[Tuple[str, str]]:
    if not _is_reset_line(lines, i):
        return None
    line = lines[i]
    code = _strip_comment(line)
    pat = re.compile(r"\bif\s*\(\s*!?\s*(%s)\s*\)" % "|".join(RESET_SIGNALS))
    off = pat.search(code).end() if pat.search(code) else 0
    sp = _assign_split(code[off:])
    if not sp:
        return None
    a, b = sp[0] + off, sp[1] + off
    rhs = code[a:b]
    val = rhs.strip()
    lead = a + (len(rhs) - len(rhs.lstrip()))
    groups = parameter_groups("\n".join(lines))
    for g in groups:
        if val in g and len(g) >= 2:
            new_val = g[(g.index(val) + 1) % len(g)]
            break
    else:
        m = _NUM.fullmatch(val)
        if m:
            size, sign, base, digits, plain = m.groups()
            if plain is not None:
                new_val = "1" if int(plain) == 0 else "0"
            else:
                radix = {"b": 2, "o": 8, "d": 10, "h": 16}[base.lower()]
                try:
                    v = int(digits.replace("_", ""), radix)
                except ValueError:
                    return None
                nv = v ^ 1
                body = str(nv) if radix == 10 else format(nv, {2: "b", 8: "o", 16: "x"}[radix]).rjust(len(digits.replace("_", "")), "0")
                new_val = f"{size or ''}'{sign}{base}{body}"
        elif val in ("'0", "'1"):
            new_val = "'1" if val == "'0" else "'0"
        else:
            return None
    new = line[:lead] + new_val + line[lead + len(val):]
    return new, f"nilai reset `{val}` -> `{new_val}`"


def op_bit_index_shift(lines: List[str], i: int) -> Optional[Tuple[str, str]]:
    line = lines[i]
    code = _strip_comment(line)
    s = code.strip()
    if not s or re.match(r"^(input|output|inout|wire|reg|logic|integer|parameter|localparam|module|for)\b", s):
        return None
    decl = declarations(lines)
    for m in re.finditer(r"(?<![\w$])([A-Za-z_]\w*)\s*\[\s*(\d+)\s*\]", code):
        name, k = m.group(1), int(m.group(2))
        if name not in decl:
            continue
        msb, lsb = decl[name]
        lo, hi = min(msb, lsb), max(msb, lsb)
        if hi == lo or not lo <= k <= hi:
            continue
        nk = k + 1 if k + 1 <= hi else k - 1
        idx_s, idx_e = m.start(2), m.end(2)
        return line[:idx_s] + str(nk) + line[idx_e:], f"`{name}[{k}]` -> `{name}[{nk}]`"
    return None


def op_state_target_swap(lines: List[str], i: int) -> Optional[Tuple[str, str]]:
    if _is_reset_line(lines, i):
        return None  # cabang reset = operator reset_value
    line = lines[i]
    sp = _assign_split(line)
    if not sp:
        return None
    groups = [g for g in parameter_groups("\n".join(lines)) if len(g) >= 2]
    if not groups:
        return None
    a, b = sp
    code = _strip_comment(line)
    for m in _ID.finditer(line, a, b):
        name = m.group(1)
        g = next((g for g in groups if name in g), None)
        if g is None:
            continue
        before, after = code[:m.start()].rstrip(), code[m.end():].lstrip()
        if before.endswith(("==", "!=")) or after.startswith(("==", "!=")):
            continue  # perbandingan state, bukan tujuan transisi
        new_name = g[(g.index(name) + 1) % len(g)]
        return line[:m.start()] + new_name + line[m.end():], f"tujuan state `{name}` -> `{new_name}`"
    return None


Operator = Callable[[List[str], int], Optional[Tuple[str, str]]]

OPERATORS_O: Dict[str, Tuple[str, Operator]] = {
    "var_swap": ("sinyal di ruas kanan diganti sinyal lain yang lebarnya sama", op_var_swap),
    "const_off_by_one": ("konstanta numerik meleset satu", op_const_off_by_one),
    "branch_swap": ("cabang ternary tertukar", op_branch_swap),
    "reset_value": ("nilai reset diubah", op_reset_value),
    "bit_index_shift": ("indeks bit konstan bergeser satu", op_bit_index_shift),
    "state_target_swap": ("tujuan transisi FSM diganti state lain", op_state_target_swap),
}


def mutate_o(text: str, only: Optional[List[str]] = None) -> List[Mutation]:
    """Semua kandidat mutasi Tier O untuk satu sumber (satu per baris per operator)."""
    lines = text.split("\n")
    out: List[Mutation] = []
    for name in only or list(OPERATORS_O):
        desc, fn = OPERATORS_O[name]
        for i, line in enumerate(lines):
            if not _keep(line, i):
                continue
            try:
                res = fn(lines, i)
            except Exception:
                res = None
            if res is None or res[0] == line:
                continue
            patched = list(lines)
            patched[i] = res[0]
            out.append(Mutation(name=name, description=desc, text="\n".join(patched), line=i + 1,
                                detail=f"{res[1]} (baris {i + 1})"))
    return out
