# Plans

This folder keeps the planning documents that were written before the repository
cleanup and the documentation pass. They are **historical planning records**, not the
current source of truth.

| File | What it planned | Status |
|---|---|---|
| `continuation-and-readme-plan.md` | README per logical folder, file inventory, and the P0–P3 research/engineering roadmap | executed; kept as a record |
| `cleanup-english-plan.md` | Remove v1 archive and DGX material, safe renames, English translation, validation | executed; kept as a record |

## Current state

- The repository is on branch `chore/repo-cleanup-english`.
- The cleanup was executed in five commits, plus one commit for
  `requirements.txt`.
- Root and per-folder READMEs exist.
- `Documentation/GLOSSARY.md`, `ARCHIVE.md`, and `FROZEN.md` exist.
- `X400` and other tier identifiers were **not renamed**; their meaning is in the
  glossary.
- Active docs, READMEs, and non-frozen code comments are English. Frozen code and
  the Indonesian originals of pre-registration documents keep their original
  language; see `Documentation/FROZEN.md`.

## Note on plan details

Both plans were written before execution. Some details therefore describe the
pre-execution state, for example “no README at the root”, “DGX present”, or the
older X400 count. Where a detail is superseded, the current README, glossary, or
`VERIFIX-FACTS.md` is authoritative.
