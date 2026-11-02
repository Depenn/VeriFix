# Laporan Progress Proyek VeriFix (Minggu 1–6)

**Proyek**: VeriFix, perbaikan bug Verilog otomatis dengan pipeline tiga agen (Localizer → Fixer → Validator) dan sebuah Orchestrator
**Periode**: 5 Oktober 2026 – 12 Oktober 2026 (Minggu 1–6)
**Sumber**: `Documentation/Week 1–6` (`Rencana.md` dan `Pelaksanaan.md` tiap minggu)

> **Koreksi 2 November 2026** (diverifikasi ulang, lihat `VERIFIX-FACTS.md`)
> - "Minggu 1–6" = fase kerja, bukan minggu kalender.
> - Dataset **737 pasangan / 156 soal** (sempat tinggal 460 karena Prob128–Prob156 tidak ter-commit,
>   lalu dibangun ulang 2 Nov).
> - Agent A, angka resmi pada soal yang tidak dipakai menyusun aturan (Prob128–156, N=272):
>   **Top-1 48,9%, Top-3 71,7%, MRR 0,620**.
>   Angka 33,3% di bawah adalah hasil awal (N=30). Akurasi ini *in-distribution*
>   (aturan dirancang dengan melihat jenis bug buatan sendiri).
> - Audit validitas 2 Nov menemukan dan memperbaiki 3 masalah: bocoran spec ke Agent B,
>   Agent A diuji pada data yang dipakai menyusunnya, dan PASS palsu Agent C pada modul
>   multi-output (221/737). Hasil 3/3 PASS Minggu 6 tetap sah setelah diuji ulang.
>   Lihat `Documentation/Perbaikan Validitas/Pelaksanaan.md`.

---

## 1. Ringkasan Eksekutif

Enam minggu pertama membangun seluruh kerangka pipeline. Lingkungan simulasi dan dataset sudah siap, dataset bug sudah terbentuk, ketiga agen sudah jadi, dan Orchestrator sudah menjalankan loop perbaikan otomatis.

| Minggu | Fokus | Status | Hasil utama |
|---|---|---|---|
| 1 | Setup lingkungan & GATE 1 | Selesai | Icarus Verilog 13.0 berjalan, 156 testbench ter-patch, **GATE 1 lolos** (0 mismatch) |
| 2 | Mesin suntik bug (dataset) | Selesai | **737 pasangan bug/fix** tervalidasi, **156/156 soal**, 12 operator |
| 3 | Agent A – Localizer | Selesai | Top-3 **73,3%**, MRR **0,554**, Top-1 33,3% (N=30) |
| 4 | Agent C – Validator | Selesai | Compile + simulasi + parse VCD + trace feedback ≤10 baris; PASS/FAIL akurat |
| 5 | Agent B – Fixer + anti-curang | Selesai | A→B→C **PASS** pada 1 pasangan; kunci testbench (hash) terbukti mendeteksi tamper |
| 6 | Orchestrator | Selesai | Loop A→B→C + rollback + batas keras; **3/3 pasangan PASS**, 7/7 unit test hijau |

Target tahap berikutnya: **Minggu 7 (GATE 2)**, menjalankan pipeline otomatis pada 30 soal.

---

## 2. Arsitektur Pipeline

```
Dataset bug (737 pasangan, Minggu 2)
        │
        ▼
Orchestrator (Minggu 6) ── tb_guard.verify() sebelum & sesudah (anti-curang)
   │
   ├─► Agent A  Localizer (rule-based, tanpa AI)   → daftar baris yang dicurigai
   ├─► Agent B  Fixer (AI, line guard, replay cache) → kandidat perbaikan
   └─► Agent C  Validator (iverilog + vvp + VCD)    → PASS/FAIL + trace feedback ≤10 baris
                    │
                    └── feedback langsung ke Agent B; rollback bila kandidat lebih buruk
```

Prinsip desain yang dipegang:
- Lokalisasi dulu, baru perbaiki. Patch dijaga tetap kecil dan terarah (*surgical*).
- Agent A tanpa AI, jadi gratis dan deterministik.
- Testbench dikunci dengan hash, sehingga AI tidak bisa mengubah testbench demi lolos.

---

## 3. Rincian per Minggu

### Minggu 1 – Setup Lingkungan & GATE 1 (5 Okt 2026)

**Yang dikerjakan**
- Verifikasi Icarus Verilog 13.0 (MSYS2) dan dependensi Python (`pyverilog`, `pyvcd`, `networkx`, dll.).
- Dataset dirapikan. Hanya `Verilog-eval` (156 soal) dan `patched` yang aktif. 9 folder besar (OpenTitan, CVA6, Ibex, dst.) dipindah ke `Dataset/_unused/`, tidak dihapus.
- `tools/patch_testbench.py` menyesuaikan 156 testbench agar kompatibel dengan Icarus. Dua penyesuaian wajib: flag `-g2012` dan pemindahan blok `$dumpvars` ke setelah deklarasi wire.
- `tools/gate1.py` dan `tools/oracle_check.py`.

**Hasil**
- **GATE 1 LOLOS**: 0 mismatch, VCD terbentuk (219 sampel terverifikasi).
- Oracle check **8/10**. Dua yang tidak terdeteksi (Prob024, Prob027) memakai gaya `always @*`. Temuan ini menjadi syarat bagi Minggu 2: injector harus mendukung gaya `assign` dan `always`.

---

### Minggu 2 – Mesin Suntik Bug (6–7 Okt 2026)

**Yang dikerjakan**
- `src/inject.py`: engine mutasi dengan **12 operator**. Engine ini mengenali konteks blok (kombinasional, sekuensial, `initial`).
- `tools/build_dataset.py`: tiap mutan dikompilasi dan disimulasikan. Hanya mutan yang kompilasinya lolos **dan** `mismatches ≥ 1` yang disimpan.

**Hasil (full rebuild `--clean`, ±6 menit)**

| Metrik | Nilai |
|---|---|
| Pasangan bug tervalidasi | **737** (target awal 80–120) |
| Soal yang tercakup | **156/156** |
| Baseline (reference harus 0 mismatch) | 156/156 lolos |
| Dibuang | 118 (tidak terdeteksi), 96 (gagal kompilasi), 1 (timeout) |
| Integritas JSON | 0 bermasalah dari 737 |

Operator terbanyak: `logic_invert` 169, `case_value` 137, `if_negate` 131, `cmp_flip` 96, `op_swap` 94, `posedge_to_negedge` 75. `blocking_to_nonblocking` menghasilkan 0 pasangan karena Icarus menolak kasus-kasusnya.

**Temuan penting**
- **Prob099**: testbench aslinya rusak (port `.Y2/.Y4` tidak ada di modul). Diperbaiki lewat `PORT_FIX` di patcher.
- **Prob053**: testbench membaca `tb_match` pada clock edge pre-NBA, sehingga hampir semua mutasi `out <= ...` tidak terdeteksi. Hanya perubahan nilai `initial` yang terdeteksi. Temuan ini mendasari operator baru `initial_value`, dan layak dibahas sebagai keterbatasan observabilitas testbench.
- `Set-Content` PowerShell menulis BOM, dan Icarus lalu mengabaikan file tersebut tanpa pesan. Semua file `.sv` uji sekarang ditulis lewat Python tanpa BOM.

---

### Minggu 3 – Agent A: Localizer (7 Okt 2026)

**Yang dikerjakan**
- `src/agent_a_localizer.py`: lokalisasi **rule-based** berbasis AST `pyverilog`. Ada 6 aturan utama, yaitu blocking di blok sekuensial, nonblocking di blok kombinasional, width, logical vs bitwise, case, dan feedback. Aturan ditambah beberapa ekstensi praktis (SENS, IF, ASSIGN, EXPR, INIT, A5v). Hasil diurutkan menurut confidence dan dibatasi `topk=10`.
- Harness evaluasi `scripts/eval30.py` (Top-1, Top-3, MRR terhadap `bug_line` ground truth).

**Hasil (30 soal acak, seed 42)**

| Metrik | Hasil | Target | Status |
|---|---|---|---|
| Found | 29/30 (96,7%) | false negative <40% | Tercapai |
| Top-1 | 10/30 (**33,3%**) | ≥40% | **Di bawah target** |
| Top-3 | 22/30 (**73,3%**) | ≥55% | Terlampaui |
| MRR | **0,554** | ≥0,5 | Terlampaui |

Satu miss-case: `Prob125_kmap3__case_value__L26`. Strategi sengaja mengutamakan recall. Top-1 yang lebih rendah adalah trade-off dari pilihan itu, dan baseline diterima tanpa tuning berlebihan.

---

### Minggu 4 – Agent C: Validator (7 Okt 2026)

**Yang dikerjakan**
- `src/agent_c_validator.py`: `validate(...)` menjalankan `iverilog -g2012`, `vvp` (timeout 90 s untuk compile, 180 s untuk simulasi), lalu mem-parse VCD dan menghasilkan `ValidationResult`. Hasilnya berisi status, mismatch, `trace_lines` (≤10 baris), dan path VCD/log.
- `tools/parse_vcd.py`: parser VCD minimal yang mencari waktu mismatch pertama.
- `scripts/test_validator.py`.

**Hasil**: 6 kasus uji (fixed dan buggy dari 4 soal) semuanya benar. Fixed menghasilkan PASS, buggy menghasilkan FAIL, dan VCD selalu terbentuk. Kontrak C→B (trace ke Agent B) dan desain *line guard* disiapkan untuk Minggu 5.

**Temuan**: deteksi PASS dari log testbench (`Mismatches: 0`) lebih andal daripada hanya mengandalkan VCD. Trace feedback saat ini baru 1–2 baris ringkas. Batas ≤10 baris terpenuhi, tetapi isinya masih bisa diperkaya.

---

### Minggu 5 – Agent B: Fixer + Anti-Curang (12 Okt 2026)

**Yang dikerjakan**
- `src/agent_b_fixer.py`:
  - prompt builder (spec + suspect ±5 baris + trace feedback)
  - **line guard** berbasis diff, dengan toleransi ±1 baris dan retry 1×
  - penolakan **no-op**
  - **replay cache** (`results/fix_<hash>.json`) agar prompt identik tidak memakai kuota
- `tools/tb_guard.py`: hash SHA-256 untuk 156 testbench (**anti-curang Lapis 1**). Dalam demo tamper, perubahan satu komentar terdeteksi dan file yang dikembalikan lolos verifikasi.
- Pengamanan API key lewat `.env` dan `.gitignore`, tanpa hardcode.

**Temuan utama: perubahan backend.** Endpoint HTTP Zen untuk model gratis `big-pickle` menolak panggilan dari luar OpenCode (403 `FreeTierError`). Backend Agent B karena itu diganti ke **CLI `opencode run` + agent `plan`**.

| Backend | Hasil |
|---|---|
| HTTP (Zen) | Gagal: *Model is unavailable* / 403 |
| CLI (`opencode run`) | guard_ok=True, **PASS**, 4,6 s, replay cache bekerja |

**Hasil E2E**: `Prob012_xnorgate__logic_invert__L8` mengalami A → B → C **PASS**, `tb_guard` bersih.

**Bug yang ditemukan dan diperbaiki saat uji**: prompt terlalu panjang untuk command line Windows (sekarang lewat stdin), `.strip()` memicu false-positive di line guard, no-op lolos secara hampa, dan session OpenCode menumpuk (kini dihapus otomatis).

---

### Minggu 6 – Orchestrator (12 Okt 2026)

**Yang dikerjakan**
- `src/orchestrator.py`: loop **iterative repair** A→B→C. Kandidat terbaik "berevolusi" dari iterasi ke iterasi, dan kandidat yang lebih buruk di-**rollback**. Skor rollback: `PASS < FAIL(mismatches kecil) < FAIL(besar) < gagal compile`. Skor ini didukung field baru `mismatches` dan `first_divergence` di Agent C.
- **Batas keras**: 5 iterasi, 900 detik, 15 panggilan API nyata per pasangan. Status akhir bisa `PASS`, `FAIL`, `LIMIT`, atau `TAMPERED`.
- `tb_guard.verify()` dijalankan sebelum dan sesudah pipeline.
- `scripts/run_pipeline.py` (driver batch) dan `scripts/test_orchestrator.py`.

**Hasil**
- Unit test: **7/7 hijau**. Tes itu mencakup urutan skor, rollback, ketiga batas keras, TAMPERED, dan baseline yang sudah PASS. Sisa 24 tes proyek tetap hijau.
- E2E 3 pasangan dengan API nyata:

| Pasangan | Operator | Baseline | Hasil | Panggilan API | Waktu |
|---|---|---|---|---|---|
| Prob012_xnorgate__logic_invert__L8 | logic_invert | FAIL (219 mismatch) | **PASS** | 0 (replay cache) | 0,24 s |
| Prob028_m2014_q4a__if_negate__L9 | if_negate | FAIL (48) | **PASS** | 1 | 4,03 s |
| Prob010_mt2015_q4a__op_swap__L8 | op_swap | FAIL (105) | **PASS** | 1 | 85,28 s |

**Bug yang diperbaiki**: `UnboundLocalError: re` di Agent C (`import re` dipindah ke module scope).

---

## 4. Pencapaian Kumulatif

| Aspek | Angka |
|---|---|
| Soal VerilogEval yang tercakup | 156 |
| Pasangan bug/fix tervalidasi | **737 (156 soal)** |
| Operator mutasi aktif | 12 (11 menghasilkan bug) |
| Akurasi lokalisasi (Top-1 / Top-3 / MRR) | **48,9% / 71,7% / 0,620 (heldout N=272, resmi)**; semua 737: 61,5% / 82,9% / 0,737; awal: 33,3% / 73,3% / 0,554 (N=30) |
| Perbaikan otomatis E2E | 3/3 PASS (sampel kecil) |
| Unit test Orchestrator | 7/7 hijau |
| Anti-curang Lapis 1 | Aktif, teruji tamper |

---

## 5. Keterbatasan & Catatan Jujur

1. **Top-1 Agent A awalnya 33,3%, di bawah target 40%.** Setelah aturan diperbaiki, Top-1 pada soal yang belum pernah dilihat (heldout) adalah 48,9%.
1b. **Spesifikasi untuk Agent B sempat bocor** (deskripsi bug, bukan `_prompt.txt`). Sudah diperbaiki 2 Nov.
2. **Evaluasi perbaikan masih sampel sangat kecil** (3 pasangan, dipilih operator-nya). Angka 3/3 PASS belum mewakili 737 pasangan. Itulah tujuan GATE 2.
3. **`temperature=0` tidak bisa dipaksakan lewat backend CLI**, jadi keluaran model gratis bersifat non-deterministik. Kasus no-op atau tanpa blok kode sempat muncul. Penjaga no-op, retry, dan Agent C sebagai penentu akhir meredam masalah ini.
4. **Token tidak terekam** di backend CLI (`usage=None`). Batas kuota dihitung dari jumlah panggilan, bukan token.
5. **Latensi model bervariasi**: satu panggilan bisa 85 detik (Prob010), padahal target ±1 menit per perbaikan.
6. **Jalur rollback baru teruji lewat unit test.** Pada E2E, ketiga perbaikan diterima di iterasi pertama, jadi rollback tidak terpakai.
7. **Eskalasi ke Agent A belum ada.** Bila Agent B gagal ≥5 iterasi, hasilnya masih `FAIL` + log saran. Eskalasi masuk pekerjaan Minggu 7.
8. **Keterbatasan dataset**: pada Prob053, mutasi timing NBA tidak terdeteksi testbench. Mutan yang lolos validasi bias ke bug yang *bisa diamati*.
9. Artefak Minggu 6 belum di-commit (sesuai instruksi saat itu).

---

## 6. Rencana Selanjutnya (Minggu 7 – GATE 2)

- Jalankan pipeline otomatis pada **30 soal** lewat `scripts/run_pipeline.py` dan ukur tingkat PASS, waktu, serta jumlah panggilan API.
- Implementasi **eskalasi ke Agent A** (lokalisasi ulang bila Agent B gagal ≥5 iterasi, counter di-reset).
- Tinjau ranking Agent A (Top-1) dan pengayaan isi trace feedback Agent C.
- Analisis kegagalan per operator untuk laporan akhir.
