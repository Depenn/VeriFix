# data/

Benchmark inputs. The large generated folders are gitignored; their manifests are
committed.

| Folder | Content | Naming |
|---|---|---|
| `injected/` | Tier S bug pairs, 737 files | `<problem>__<operator>__L<line>.json` |
| `injected_o/` | Tier O bug pairs, 950 + `manifest.json` | same pattern, Tier O operators |
| `stitched/` | Tier X assemblies and manifests | `<pair>/{buggy,ref,tb}.sv`, `spec.txt`, `meta.json` |
| `tier_r/` | 16 CirFix scenarios + `manifest.json` + MIT licence | `<scenario>/...` |

## `injected` JSON schema

| Field | Meaning |
|---|---|
| `problem` | VerilogEval problem name |
| `operator` | Mutation operator |
| `description` | Bug description (answer key; never in the prompt) |
| `bug_line` | 1-based bug line in the buggy module |
| `detail` | Mutation detail |
| `mismatches`, `samples` | Simulation result |
| `reference`, `testbench` | Relative paths |
| `buggy`, `fixed` | Buggy and correct source |

`fixed` is the correct module but the model never sees it. `bug_line` and
`description` are answer keys.

## Important

Do not add files to `data/injected/` or `data/injected_o/`: `VERIFIX-FACTS.md` checks
`ls data/injected | wc -l` = 737 and `data/injected_o` = 951. Put documentation in
this README instead.

Tier X and Tier R folders are generated. Rebuild with `tools/build_tier_x.py` and
`tools/tier_r_cirfix.py`; do not patch them by hand.

## Line endings

`data/injected/` is checked out with CRLF because the F6 hashes in
`eval/f6_benchmark_sha256.json` were recorded on a Windows checkout. Git stores LF
and `.gitattributes` applies CRLF on checkout. `data/injected_o/`, `data/stitched/`,
and `data/tier_r/` stay LF; their hashes were recorded on LF.
