# data/stitched/

Tier X: the same bug placed in a larger assembled module.

| Folder | Pairs on disk | Meaning |
|---|---|---|
| `X400/` | 47 pairs + `manifest.json` | 400-line dev assemblies (F1) |
| `X400_tune/` | `manifest.json` only | 400-line dev tuning set; rebuild |
| `X150_heldout/` | `manifest.json` only | 150-line heldout; rebuild |
| `X400_heldout/` | `manifest.json` only | 400-line heldout; rebuild |
| `OX400/` | `manifest.json` only | Tier O 400-line; rebuild |

Each pair folder contains:

| File | Visible to Agent B? | Meaning |
|---|---|---|
| `buggy.sv` | yes | `TopModule` with the target bug |
| `spec.txt` | yes | Combined specification |
| `tb.sv` | no | Differential testbench (`RefModule` vs `TopModule`) |
| `ref.sv` | **no** | Correct `RefModule` |
| `meta.json` | **no** (except K4 fragment range) | `bug_lines`, `fragment`, fillers, seed |

Rebuild:

```bash
# X400 dev (48 F1 pairs)
python tools/build_tier_x.py --lines 400 --pairs-file eval/f1_x400_build.txt

# X400_tune (386 dev pairs)
python tools/build_tier_x.py --lines 400 --pairs-file eval/a3_tune_x400_build.txt --out data/stitched/X400_tune

# X150 heldout
python tools/build_tier_x.py --lines 150 --pairs-file eval/a3_heldout_x400_build.txt --out data/stitched/X150_heldout

# X400 heldout
python tools/build_tier_x.py --lines 400 --pairs-file eval/a3_heldout_x400_build.txt --out data/stitched/X400_heldout

# OX400
python tools/build_tier_x.py --lines 400 --pairs-file eval/f6_o_pairs.txt --out data/stitched/OX400 --injected data/injected_o
```

“X” means **stitched**; the number is the target line count. See
`Documentation/GLOSSARY.md`.

The four checks in `Documentation/F1/Rencana.md` §5.2 must pass before a pair is
kept: correct vs correct 0 mismatch on 3 seeds, buggy vs correct fails, replacing the
target fragment gives 0 mismatch, and only the target outputs mismatch.
