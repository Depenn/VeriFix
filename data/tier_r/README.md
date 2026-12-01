# data/tier_r/

Tier R: 16 human-planted CirFix scenarios that pass the four feasibility checks.

| File | Meaning |
|---|---|
| `<scenario>/buggy.sv` | Buggy module |
| `<scenario>/ref.sv` | Correct module |
| `<scenario>/tb.sv` | Differential testbench |
| `<scenario>/spec.txt` | Neutral spec + port list |
| `<scenario>/meta.json` | `bug_lines`, project, source |
| `manifest.json` | SHA-256 per file and feasibility results |
| `LICENSE-CirFix` | MIT licence from the CirFix repository |

Source: `github.com/hammad-a/verilog_repair`, branch `iverilog`, MIT. The original
CirFix testbenches are only used as an informational check; the pipeline uses the
generated differential testbench.

Rebuild: `python tools/tier_r_cirfix.py --src <extracted CirFix folder>`.

Tier R modules are short (16–102 lines), so this tier tests bug type, not length.
