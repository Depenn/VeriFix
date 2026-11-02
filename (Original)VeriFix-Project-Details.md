> **HISTORIS — TIDAK BERLAKU.** Ini proposal awal (Llama + LoRA, Verilator, Docker, 9 bulan).
> Scope sudah dipangkas pada 5 Okt 2026. Acuan yang berlaku: `VERIFIX-FACTS.md`.

# VeriFix: Autonomous Multi-Agent System for Verilog Bug Localization and Functional Repair

## Project Details

---

## 1. Problem Statement

Hardware verification consumes more than 50-70% of the total design cycle in semiconductor development. While Large Language Models (LLMs) have shown promise in *generating* RTL code from natural language specifications, their ability to *debug and repair* existing buggy code remains limited. General-purpose LLMs (GPT-4, Claude, etc.) often produce "logic hallucinations" when fixing Verilog — semantically plausible but functionally incorrect code.

Current approaches fall into two camps, neither of which fully solves the problem:

1. **Manual debugging** — time-consuming, requires deep hardware expertise, does not scale
2. **LLM-based generation** — good at writing new code, poor at targeted bug repair, prone to breaking surrounding logic

**VeriFix** bridges this gap by combining targeted bug localization with iterative LLM-based repair and automated simulation-based validation.

---

## 2. Proposed Solution

VeriFix is a multi-agent system comprising three specialized agents working in a closed loop:

```
                          ┌─────────────────────────────┐
                          │  ORCHESTRATOR (verifix.py)   │
                          └─────────────────────────────┘
                                     │
         ┌───────────────────────────┼───────────────────────────┐
         ▼                           ▼                           ▼
┌──────────────────┐      ┌──────────────────┐      ┌──────────────────────┐
│    AGENT A       │      │    AGENT B       │      │    AGENT C           │
│  (The Localizer) │ ──►  │  (The Fixer)     │ ──►  │  (The Validator)     │
│                  │      │                  │      │                      │
│ Rule-based +     │      │  Llama 3.1 8B    │      │  Verilator + VCD     │
│ prompt-based LLM │      │  + LoRA fine-tune│      │  + trace parser      │
└──────────────────┘      └──────────────────┘      └──────────────────────┘
                                 ▲                           │
                                 │      trace feedback       │
                                 └───────────────────────────┘
                                    (max 5 iterations, then
                                     → Agent A re-localization)
```

### Agent A: The Localizer

- **Approach**: Hybrid — deterministic rule-based pattern matching (AST) + prompt-based LLM
- **Input**: Verilog module (broken) + optional natural language spec
- **Output**: Suspected line numbers and signal names likely containing bugs
- **Accuracy target**: ~60-70% on first pass
- **Role in pipeline**: Reduces search space for Agent B from full module to specific lines (3-10 lines typical)

**Detection capabilities (rule-based)**:
- Blocking vs non-blocking assignment misuse
- Bit-width mismatches in assignments
- Missing sensitivity list entries in `always @(*)`
- Combinational loop detection
- Incomplete FSM state transition coverage

**Detection capabilities (prompt-based)**:
- Logic errors (wrong operator, wrong condition)
- Off-by-one errors in counters and comparators
- FSM state encoding errors
- Datapath control signal mismatches

### Agent B: The Fixer

- **Approach**: Fine-tuned Llama 3.1 8B via LoRA with Fill-in-Middle (FIM) replacement
- **Input**: Localization result from Agent A + trace feedback from Agent C (if iterating)
- **Output**: Fixed Verilog module with targeted line replacements
- **Fine-tuning**: LoRA adapter (~2-5 GB) trained on hybrid dataset of synthetic + real bug-fix pairs
- **Training infrastructure**: NVIDIA DGX Spark (GB10, 128 GB unified memory)

**Strategy progression**:
1. **Phase 1 (semester 1)**: FIM-based — replace only lines identified by Agent A
2. **Phase 2 (semester 2)**: MEIC-inspired — add rollback mechanism + trace-aware refinement

**Iterative refinement logic**:
- Generate fix candidate based on localization + spec + optional trace feedback
- Submit to Agent C for validation
- If validation fails and iteration < 5: receive trace feedback + re-fix
- If validation fails and iteration >= 5: trigger Agent A re-localization with trace data
- If validation passes: return fixed module + termination report

### Agent C: The Validator

- **Approach**: Verilator-based simulation with VCD trace extraction
- **Input**: Fixed Verilog module from Agent B
- **Output**: Pass/fail verdict + cycle-by-cycle signal trace (VCD) on failure
- **Simulator**: Verilator (Verilog → C++ compiled simulation)
- **Target core**: picorv32 (RISC-V RV32IMC, ~1500 lines)
- **Test harness**: C++ harness providing clock, reset, and test program loading

**Validation pipeline**:
1. Compile fixed Verilog with Verilator (`--cc --trace`)
2. Compile C++ harness + generated simulation executable
3. Run simulation with RISC-V test binary
4. Compare final program output (register file state, memory state) against golden reference
5. On pass: return success
6. On fail: extract VCD trace, parse signal values per cycle, generate structured feedback for Agent B

### Orchestrator

- **Approach**: Centralized Python script (`verifix.py`)
- **Structure**: Single entry point, modular agent files
- **Iteration management**: Counter per bug, reset on Agent A re-invocation
- **Reporting**: Generates structured output — number of iterations, which lines changed, validation results

```
verifix/
├── verifix.py              # Orchestrator
├── agent_a_localizer.py    # Rule-based + prompt-based localization
├── agent_b_fixer.py        # FIM/MEIC-based bug fixer
├── agent_c_validator.py    # Verilator harness + VCD parser
├── models/
│   └── verilog-llama/       # LoRA adapter + base model config
├── data/
│   ├── synthetic/           # BugGen-generated bug-fix pairs
│   └── real/                # Curated real bugs from open-source commits
└── utils/
    ├── vcd_parser.py        # VCD trace extraction and formatting
    └── report.py            # Structured output generation
```

---

## 3. Dataset

### Sources

| Source | Type | Size Target | Purpose |
|--------|------|-------------|---------|
| BugGen pipeline | Synthetic bug-fix pairs | 1000-5000 pairs | Quantity training — covers basic bug patterns |
| Open-source commits | Real bugs curated from GitHub (picorv32, OpenTitan, CVA6) | 50-100 pairs | Quality training — complex logic bugs |

### Bug Types Covered

| Category | Examples |
|----------|---------|
| Blocking/non-blocking | `=` used in sequential block, `<=` used in combinational block |
| Bit-width mismatch | `reg [7:0] a; a = 16'hFFFF;` |
| Off-by-one | `if (counter > 8)` instead of `if (counter >= 8)` |
| FSM errors | Missing state, wrong transition, unreachable state |
| Operator errors | `&` instead of `&&`, `|` instead of `||` |
| Missing sensitivity | `always @(a)` instead of `always @(*)` |
| Combinational loop | Feedback path without register break |
| Datapath/control mismatch | Wrong signal used as mux select, wrong enable condition |

### Split Strategy

| Set | Composition | Size | Usage |
|-----|------------|------|-------|
| Training | 90% synthetic + 10% real | ~1000-5000 pairs | LoRA fine-tuning |
| Validation | Real bugs (held out from training) | ~10-20 pairs | Hyperparameter tuning, early stopping |
| Test (sealed) | Bugs from **different module** than training set | ~5-10 pairs | Final evaluation — never touched during development |

---

## 4. Training Plan

### Model
- **Base**: Llama 3.1 8B
- **Method**: LoRA (Low-Rank Adaptation)
- **Infrastructure**: NVIDIA DGX Spark (GB10, 128 GB unified memory, Blackwell GPU)
- **Adapter size**: ~2-5 GB

### Timeline

| Phase | Period | Activity |
|-------|--------|----------|
| Data preparation | Month 1-3 | BugGen pipeline, dataset curation, cleaning, split |
| Initial fine-tune | Month 3-4 | First LoRA pass, evaluate on validation set |
| Iteration 1 | Month 4-5 | Adjust hyperparameters, dataset composition |
| Iteration 2 | Month 5-6 | Final training, evaluate on test set |
| Production inference | Month 6+ | Deploy adapter + base model, run full pipeline |

### Expected Training Cost

With 128 GB unified memory and LoRA:
- Effective batch size: 3-5× larger than typical 24 GB GPU
- Training time per epoch (5000 samples): approximately 2-4 hours
- Total training iterations: 5-10 epochs over 2-3 refinement rounds

---

## 5. Evaluation & Benchmarking

### Development Benchmarks (Weekly)

- **Source**: 10-20 custom-injected bugs on picorv32
- **Metrics**: Pass@1, average iterations per bug, % resolved within 5 iterations
- **Purpose**: Regression testing, rapid feedback during development

### Standardized Benchmark (Mid-term & Final)

- **Source**: HDL-FixBench (57 real bugs from OpenTitan, CVA6, and other open-source cores)
- **Metrics**: Pass@1, average iterations per bug, localization accuracy (hit rate)
- **Purpose**: Comparable evaluation against academic baseline

### Success Criteria

| Metric | Mid-term Target (Month 6) | Final Target (Month 9) |
|--------|--------------------------|------------------------|
| Pass@1 on HDL-FixBench | >70% | >80% |
| Average iterations per successful fix | <3 | <2.5 |
| Bugs resolved within 5 iterations | >85% | >90% |
| Localization hit rate (>50% lines correct) | >75% | >85% |

---

## 6. Development Roadmap

### Phase 1: Foundation (Month 1)

| Task | Description |
|------|-------------|
| Environment setup | Install Verilator, configure picorv32, write C++ test harness |
| Project setup | Repository structure, Python packaging, CI |
| Paper study | Deep read of LiK, BugGen, MEIC, HDL-FixBench, CodeV |

### Phase 2: Core Pipeline (Month 2-3)

| Task | Description |
|------|-------------|
| Agent A v1 | Rule-based pattern matcher for common bug types + prompt template |
| Agent C v1 | Verilator harness: compile, simulate, compare output, capture VCD |
| Orchestrator v1 | Basic A→B→C loop with iteration counter |
| BugGen implementation | Generate initial synthetic bug dataset |

### Phase 3: Fine-Tuning (Month 3-6)

| Task | Description |
|------|-------------|
| Dataset assembly | Clean BugGen output + curated real bugs, split train/val/test |
| LoRA fine-tune | Initial training, hyperparameter search |
| Agent B integration | Replace placeholder with fine-tuned model |
| Pipeline evaluation | Test on development benchmarks, iterate on fine-tuning |

### Phase 4: Enhancement (Month 6-8)

| Task | Description |
|------|-------------|
| MEIC upgrade | Rollback mechanism, score-based candidate selection |
| Trace feedback integration | Structured VCD parsing → actionable feedback for Agent B |
| Agent A upgrade | Improve rule coverage, optimize prompt templates |
| HDL-FixBench evaluation | Systematic benchmark run, error analysis |

### Phase 5: Finalization (Month 8-9)

| Task | Description |
|------|-------------|
| Docker packaging | Full system containerization |
| Documentation | Architecture docs, user guide (CLI reference) |
| Final evaluation | Full HDL-FixBench run + report generation |
| Paper/manuscript | Project write-up for submission |

---

## 7. Technology Stack

| Component | Technology | Justification |
|-----------|-----------|---------------|
| LLM Backbone | Llama 3.1 8B | Best community support, good code knowledge, feasible LoRA size |
| Fine-tuning | LoRA + PEFT + HuggingFace TRL | Standard toolchain, well-documented |
| Simulator | Verilator | 10-50× faster than Icarus for RISC-V cores, VCD trace support |
| Target Core | picorv32 | ~1500 lines, simple architecture, good documentation |
| Orchestration | Python 3.11+ | Simplicity, ML ecosystem compatibility |
| Dataset Generation | BugGen-style multi-agent pipeline | Automatic validation, high throughput |
| VCD Parsing | pyvcd / custom parser | IEEE standard, well-defined format |
| Containerization | Docker | Industry standard, enterprise-ready |
| Benchmark | HDL-FixBench | Repository-level real bugs, Docker-based evaluation |

---

## 8. Risks and Mitigation

| Risk | Impact | Likelihood | Mitigation |
|------|--------|------------|------------|
| BugGen pipeline too complex | Delayed dataset generation | Medium | Start with simpler mutation-based generation; upgrade later |
| Fine-tuning produces weak results | Low pass@1 rate | Low | LoRA enables quick iteration; fallback to prompt-based Agent B if needed |
| Verilator harness complexity | Delayed Agent C | Medium | picorv32 has reference harness; adapt rather than build from scratch |
| Simulation overhead too high | Slow iteration feedback | Low | picorv32 is small; Verilator is fast for this core size |
| Overfitting to synthetic dataset | Good on training, poor on real bugs | Medium | Test on sealed set from *different* module; real bugs in train set |
