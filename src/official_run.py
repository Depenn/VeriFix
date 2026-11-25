"""Pengaman run resmi v3 (Blueprint v3 §4.3 dan F0).

Semua hasil v3 ditulis di bawah `results/v3/`. Di sana hanya backend `http`
(tanpa tool) yang boleh dipakai: jalur `cli`/`cli_sandbox` pernah membiarkan
model membaca kunci jawaban (FACTS §6d), jadi angka resmi tidak boleh berasal
dari jalur itu. Hasil v1 di folder `results/` lain adalah arsip.
"""

from __future__ import annotations

import os
from pathlib import Path
from typing import Mapping, Optional

ROOT = Path(__file__).resolve().parent.parent
V3_RESULTS = ROOT / "results" / "v3"


def is_official(out_dir: str | Path) -> bool:
    p = Path(out_dir)
    p = (p if p.is_absolute() else ROOT / p).resolve()
    try:
        p.relative_to(V3_RESULTS.resolve())
        return True
    except ValueError:
        return False


def check_official_backend(out_dir: str | Path, env: Optional[Mapping[str, str]] = None) -> None:
    """Hentikan run kalau `out_dir` ada di `results/v3/` tapi backend bukan `http`."""
    env = os.environ if env is None else env
    if not is_official(out_dir):
        return
    backend = (env.get("FIXER_BACKEND") or "").strip().lower()
    if backend != "http":
        raise SystemExit(
            f"run resmi v3 ({out_dir}) wajib FIXER_BACKEND=http, sekarang {backend or '(kosong = bawaan cli_sandbox)'}"
        )
