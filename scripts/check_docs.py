"""Check that the repository documentation is complete and the data counts are intact.

Run from the repo root:

    python scripts/check_docs.py

The script is intentionally dependency-free (standard library only).
"""

from __future__ import annotations

import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent

REQUIRED_READMES = [
    "README.md",
    "src/README.md",
    "tools/README.md",
    "scripts/README.md",
    "tests/README.md",
    "eval/README.md",
    "eval/a3_cache/README.md",
    "data/README.md",
    "data/stitched/README.md",
    "data/tier_r/README.md",
    "Dataset/README.md",
    "Dataset/Verilog-eval/README.md",
    "Dataset/patched/README.md",
    "Dataset/HDLBits_solution/README.md",
    "results/README.md",
    "results/v3/README.md",
    "Documentation/README.md",
    "Documentation/F1/README.md",
    "Documentation/F2/README.md",
    "Documentation/F3/README.md",
    "Documentation/F4/README.md",
    "Documentation/F5/README.md",
    "Documentation/F6/README.md",
    "Documentation/F7/README.md",
    "Documentation/F7/tables/README.md",
    "Documentation/F7/figures/README.md",
    "Documentation/Plans/README.md",
]

# Every run folder under results/v3 and every phase folder under Documentation/F*
# must have a README. Cell folders are intentionally excluded: they are described
# by the run README.
REQUIRED_READMES += [str(p.relative_to(ROOT)) + "/README.md" for p in sorted((ROOT / "results" / "v3").iterdir()) if p.is_dir()]
REQUIRED_READMES += [str(p.relative_to(ROOT)) + "/README.md" for p in sorted((ROOT / "Documentation").glob("F*")) if p.is_dir()]

REQUIRED_DOCS = [
    "Documentation/GLOSSARY.md",
    "Documentation/ARCHIVE.md",
    "Documentation/FROZEN.md",
    "Documentation/Plans/cleanup-english-plan.md",
    "Documentation/Plans/continuation-and-readme-plan.md",
]

EXPECTED_COUNTS = [
    ("data/injected", "*.json", 737),
    ("data/injected_o", "*.json", 951),
    ("data/stitched/X400", "*", 48),
    ("Dataset/Verilog-eval", "*_test.sv", 156),
    ("Dataset/patched", "*_test.sv", 156),
]

# READMEs must not be placed in these folders: the FACTS count commands inspect them.
FORBIDDEN_README_DIRS = [
    "data/injected",
    "data/injected_o",
    "data/stitched/X400",
    "data/stitched/X400_tune",
    "data/stitched/X150_heldout",
    "data/stitched/X400_heldout",
    "data/stitched/OX400",
]

LINK = re.compile(r"\[[^\]]*\]\(([^)]+)\)")


def check_required() -> list[str]:
    errors = []
    for rel in REQUIRED_READMES + REQUIRED_DOCS:
        if not (ROOT / rel).exists():
            errors.append(f"missing: {rel}")
    return errors


def check_counts() -> list[str]:
    errors = []
    for rel, pattern, expected in EXPECTED_COUNTS:
        got = len(list((ROOT / rel).glob(pattern)))
        if got != expected:
            errors.append(f"count {rel}/{pattern}: expected {expected}, got {got}")
    return errors


def check_forbidden() -> list[str]:
    errors = []
    for rel in FORBIDDEN_README_DIRS:
        p = ROOT / rel / "README.md"
        if p.exists():
            errors.append(f"README must not be inside a counted data folder: {p}")
    return errors


def check_links() -> list[str]:
    errors = []
    for p in sorted(ROOT.rglob("*.md")):
        if ".git" in p.parts:
            continue
        text = p.read_text(encoding="utf-8", errors="ignore")
        for target in LINK.findall(text):
            if target.startswith(("http://", "https://", "mailto:", "#")):
                continue
            clean = target.split("#", 1)[0].strip()
            if not clean:
                continue
            dest = (p.parent / clean).resolve()
            if not dest.exists():
                errors.append(f"broken link in {p.relative_to(ROOT)}: {target}")
    return errors


def main() -> int:
    errors = check_required() + check_counts() + check_forbidden() + check_links()
    if errors:
        print("DOCUMENTATION CHECK FAILED")
        for e in errors:
            print(" ", e)
        return 1
    print("documentation check passed")
    return 0


if __name__ == "__main__":
    sys.exit(main())
