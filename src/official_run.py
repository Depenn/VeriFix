"""Safety guard for official v3 runs (Blueprint v3 §4.3 and F0).

All v3 results are written under `results/v3/`. There only the `http` backend
(no tools) may be used: the `cli`/`cli_sandbox` paths once let the model read
the answer key (FACTS §6d), so official numbers must not come from that path.
v1 results in the other `results/` folders are archive.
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
    """Abort the run if `out_dir` is inside `results/v3/` but the backend is not `http`."""
    env = os.environ if env is None else env
    if not is_official(out_dir):
        return
    backend = (env.get("FIXER_BACKEND") or "").strip().lower()
    if backend != "http":
        raise SystemExit(
            f"official v3 run ({out_dir}) requires FIXER_BACKEND=http, got {backend or '(empty = default cli_sandbox)'}"
        )
