# F7: Paper Citation Verification (Blueprint §8 rule 7)

- Checked 27 November 2026 against the original PDFs. PDFs are stored in
  `../papers/` (outside the repo), with a source index in `../papers/SOURCES.md`.
- **Only numbers in the “Verified” table may be quoted in the report and slides.**
- The link list came from the user (made with NotebookLM). The title of each PDF was
  checked after download.

## Verified

| Paper | Claim that may be quoted | Location in the PDF |
|---|---|---|
| **ARSP** (arXiv 2508.16517) | 142 of 145 bugs (97.93%) lie entirely inside one semantic fragment. Bugs come from 42 modules: the MEIC benchmark + a private industrial dataset (not all are real bugs). Fragments: median 34 lines, mean 28.3, 90th percentile 51 lines. One fragment is 14.6% of a module on average | bug-study section (near Figure 3) |
| **ChipV-RTL** (arXiv 2602.00704; called “LocalV” in the summary) | Information locality cuts the context needed by **70.8% (RTL Agent), 54.8% (Merger Agent), 61.6% (Debugger Agent)** on REALBENCH | Figure 8 + text, p. 9 |
| **CirFix** (ASPLOS 2022, DOI **10.1145/3503222.3507763**) | 32 defect scenarios. *Plausible* repairs 21/32, *correct* 16/32. Defects planted by three hardware experts. Projects: 6 from a VLSI course + 5 from OpenCores (11). Simulator: Synopsys VCS | abstract; Table 2 (projects), Table 3 (defects), evaluation section |

## Corrections to old documents

| Old claim | Fact | Where |
|---|---|---|
| “LocalV reports 60–70%” (token reduction) | 54.8–70.8% of context, depending on the agent (Figure 8). The arXiv title is ChipV-RTL | blueprint §3 RQ4. Not changed in the blueprint; the report uses this number |
| CirFix DOI `10.1145/3503222.3507727` (NotebookLM list) | `10.1145/3503222.3507763` (printed in the PDF, matches DBLP) | user link list |
| “HDL-FixBench: best 40.3%, 57 bugs” | **Paper not found** (blueprint D7, 24 Nov). Removed from slides, Q&A, FACTS (27 Nov) and replaced with verified CirFix/ARSP | FACTS §2/§3/§8 |

## Not verified (do not quote numbers until a PDF is available)

- HWE-Bench (arXiv 2604.14709), RTL-Repair (ASPLOS 2024), “What Do RTL Repair
  Benchmarks Actually Measure?” (arXiv 2610.28595). All three are mentioned in the
  blueprint but are not in the user’s PDF list.
- The qualitative claim “cheap → strong model ladder (AutoChip, C2HLSC)” (blueprint
  §4.4). Check before use.
- Other papers in the list (AutoVeriFix, AutoChip, ChipSeek, DeepRTL, EARL, HiVeGen,
  VeriPrefer, LLM4SecHW, QiMeng, REvolution, RTLRepoCoder, VFlow, VeriOpt, VeriRAG,
  VeriReason, C2HLSC, HLS-Eval, SAGE-HLS): PDFs exist and titles match. Numbers from
  each paper are checked when they are about to be quoted.

## How to check

- Text is extracted with `pdftotext -layout`. In two-column PDFs, sentences can be
  cut. For example, the ChipV-RTL number was not found by `grep` and only appeared
  after the page was rendered.
- **Numbers not found by text search must be checked visually before being declared
  absent.**
