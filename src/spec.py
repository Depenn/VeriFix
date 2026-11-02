"""Spesifikasi soal yang boleh dilihat Agent B.

Agent B hanya boleh menerima spesifikasi asli VerilogEval
(`Dataset/Verilog-eval/<problem>_prompt.txt`), yaitu deskripsi rangkaian
dalam bahasa manusia. Field `description`/`detail` di `data/injected/*.json`
ditulis oleh mesin suntik bug ("kondisi if dibalik") dan merupakan **kunci
jawaban**, jadi tidak boleh dikirim ke AI.

Sengaja tidak ada fallback: kalau file spec tidak ada, lebih baik error
daripada diam-diam mengirim sesuatu yang lain.
"""

from __future__ import annotations

from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
SPEC_DIR = ROOT / "Dataset" / "Verilog-eval"


def spec_path(problem: str) -> Path:
    return SPEC_DIR / f"{problem}_prompt.txt"


def load_spec(problem: str) -> str:
    """Isi `<problem>_prompt.txt`. FileNotFoundError kalau tidak ada."""
    p = spec_path(problem)
    if not p.exists():
        raise FileNotFoundError(f"spesifikasi asli tidak ditemukan: {p}")
    return p.read_text(encoding="utf-8").strip()
