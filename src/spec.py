"""Problem specification that Agent B may see.

Agent B may only receive the original VerilogEval specification
(`Dataset/Verilog-eval/<problem>_prompt.txt`), i.e. a human-language circuit
description. The `description`/`detail` fields in `data/injected/*.json` are
written by the bug injector ("if condition inverted") and are **answer keys**,
so they must never be sent to the AI.

There is deliberately no fallback: if the spec file is missing, an error is
better than silently sending something else.
"""

from __future__ import annotations

from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
SPEC_DIR = ROOT / "Dataset" / "Verilog-eval"


def spec_path(problem: str) -> Path:
    return SPEC_DIR / f"{problem}_prompt.txt"


def load_spec(problem: str) -> str:
    """Contents of `<problem>_prompt.txt`. FileNotFoundError if it is missing."""
    p = spec_path(problem)
    if not p.exists():
        raise FileNotFoundError(f"original specification not found: {p}")
    return p.read_text(encoding="utf-8").strip()
