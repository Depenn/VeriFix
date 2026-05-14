# VeriFix

Autonomous multi-agent system for Verilog bug localization and functional repair. Senior project, CS Year 2, solo + 1 data-collection teammate, 2 semesters.

## Language

**Localize**:
Menentukan baris/signal spesifik yang mengandung bug — bukan cuma "module X rusak".
_Avoid_: Detect, find, identify (too vague)

**Fix**:
Memperbaiki bug di kode Verilog yang sudah ada. Bukan generate dari spec.
_Avoid_: Generate, create, write

**Validate**:
Compile + simulate + compare output dengan testbench reference — bukan sekedar compile-check.
_Avoid_: Verify, check (ambiguous)

**Trace**:
Cycle-by-cycle signal dump dari simulator (VCD). Bukan cuma pass/fail message.
_Avoid_: Log, output

**Iteration**:
Satu siklus `fix → validate`. Counter di-reset kalo Agent A di-invoke ulang.
_Avoid_: Round, attempt

**Testbench (wajib)**:
Kode Verilog/C++ yang provide stimulus dan golden reference. Wajib di semua input.
_Avoid_: Test, tester, sim-file

**Spec (opsional)**:
Natural language description of intended module behavior. Opsional — kalo ada, dipake buat chain-of-thought reasoning.

## Relationships

- **Agent A (The Localizer)** → **Agent B (The Fixer)**: Agent A mengirim suspected line numbers ke Agent B
- **Agent B** → **Agent C (The Validator)**: Agent B mengirim `fixed.v` ke Agent C
- **Agent C** → **Agent B**: Validator mengirim trace feedback langsung ke Agent B (bukan Agent A)
- **Agent C** → **Agent A**: Cuma terjadi kalo Agent B gagal ≥5 iterasi — indikasi lokalisasi awal salah
- **Orchestrator** → semua: Centralized `verifix.py` yang panggil tiap agent secara berurutan

## Example dialogue

> **Dev:** "Kalo trace feedback gagal, kenapa ga balik ke Agent A langsung?"
> **Domain expert:** "Karena Agent A cuma static analysis — dia liat kode doang, ga ngerti timing. Agent B butuh tau 'line 42 salah karena signal pc di cycle 142 ga berubah' — itu actionable buat B, bukan A."
> **Dev:** "Kapan balik ke A?"
> **Domain expert:** "Kalo B udah gagal 5 kali. Berarti lokalisasi awal emang salah."

## Flagged ambiguities

- **"Bug report"** vs **"Location"**: Bedain laporan dari user vs output Agent A. Pake "localization result" buat output Agent A.
- **"Spec"** vs **"Testbench"**: Bukan hal yang sama. Spec = natural language (opsional). Testbench = executable verification (wajib).
- **"Fix"** vs **"Regenerate"**: Fix = modify existing code. Jangan pake "generate" atau "create" untuk proses fix.
