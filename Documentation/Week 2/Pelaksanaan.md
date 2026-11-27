> **ARSIP v1 (label 27 Nov 2026).** Dokumen fase v1 (Okt–Nov 2026), disimpan sebagai riwayat, bukan acuan. Scope, angka, dan status yang berlaku ada di `VERIFIX-FACTS.md`; rencana aktif di `VeriFix-Project-Details(new).md` (Blueprint v3).

# Week 2 - Pelaksanaan

**Periode**: Minggu 2
**Status**: Selesai
**Tanggal Pelaksanaan**: 6–7 Oktober 2026

## Ringkasan

Minggu 2 berhasil membangun mesin suntik bug lengkap (`src/inject.py`) dan harness validasi (`tools/build_dataset.py`). Hasil melampaui target signifikan: **737 pasangan bug/fix tervalidasi**, mencakup **156/156 soal VerilogEval** dengan **12 operator** aktif. Full rebuild `--clean` memakan waktu ~6,0 menit.

## Pekerjaan yang Dikerjakan

### 1. Implementasi Injector (`src/inject.py`)
Dikembangkan engine mutasi terarah dengan konteks berbasis stack `begin/end` (`_block_kind`) untuk membedakan blok kombinasi (`always @*`), sekuensial (`always @(posedge/negedge ...)`), dan `initial`. Ditambahkan juga `_label_toggle` untuk menangani pola multi-baris (`initial q = v;` vs `initial` lalu `assignment`).

**Operator yang diaktifkan (12):**
1. `logic_invert` – invert logika/bitwise pada ekspresi
2. `if_negate` – negasi kondisi `if`
3. `op_swap` – tukar operator terkait (mis. + - , & | , dll. dengan guard aman)
4. `cmp_flip` – flip perbandingan, **dibatasi hanya ke LHS assignment/ekspresi relevan** (tidak membalik `<=`/`>=` secara sembarangan)
5. `case_value` – ubah nilai konstanta dalam `case`
6. `posedge_to_negedge` – ubah edge clock
7. `nonblocking_to_blocking` – `<=` ↔ `=` dengan pertimbangan konteks blok
8. `blocking_to_nonblocking` – kebalikan (tercatat 0 tervalidasi karena Icarus menolak beberapa kasus gaya tertentu)
9. `width_truncate` – truncasi lebar bit
10. `paren_drop` – hilangkan tanda kurung
11. `sens_drop` – drop item dalam sensitivity list (`@(*)`/posedge)
12. `initial_value` – **operator baru hasil temuan Prob053**. Menangani pola inline `initial q = v;` maupun dua baris (`initial` lalu `q = v;`), skip nilai mengandung `x/z`.

Perbaikan kecil: duplikasi docstring di `op_sens_drop` diperbaiki (menghilangkan syntax error). Semua terdaftar di `OPERATORS`.

### 2. Harness Build Dataset (`tools/build_dataset.py`)
- **Penyimpanan JSON unik per baris**: mengubah format nama file menjadi `ProbXXX__{operator}__L{mut.line}.json`. Ini mencegah penimpaan ketika satu (problem,operator) menghasilkan banyak mutan sah pada baris berbeda (terutama soal padat seperti Prob141). Dampak: jumlah berkas JSON menjadi **737** (sebelumnya terpotong oleh dedup per (problem,operator)).
- Validasi ketat: hanya simpan jika `mismatches >= 1` dan simulasi selesai valid. Reference diuji sebagai baseline (harus mismatch 0).
- Penanganan I/O: print dengan flush dan logging terpisah ke `work/build_dataset.log` untuk mengatasi buffering PowerShell saat pipe panjang.
- Timeout per kasus untuk menghindari hang.

### 3. Temuan Penting Saat Validasi

**Prob099 (testbench rusak di dataset)** – Testbench asli memanggil instansiasi dengan `.Y2/.Y4` padahal modul reference hanya memiliki `Y1/Y3`. Diperbaiki melalui `PORT_FIX` di `tools/patch_testbench.py`. Setelah perbaikan, baseline Prob099 lolos (0 mismatch). Hanya 1 kasus dari 156 yang bermasalah.

**Prob053 (temuan kunci)** – Testbench Prob053 membaca `tb_match` (continuous assign) pada clock edge **pre-NBA (Non-Blocking Assignment)**. Akibatnya banyak mutasi nilai yang terjadi pada `out <= ...` (termasuk `out <= in`) **tidak terdeteksi** (0 mismatch). Satu-satunya mutasi yang terdeteksi adalah perubahan **nilai `initial`**: `initial out = 0` vs `1` menghasilkan mismatch **1** pada `t=5` (pre-NBA first edge). Temuan empiris ini menjadi justifikasi kuat penambahan operator `initial_value`. Ini juga bahan diskusi menarik untuk laporan (keterbatasan observabilitas testbench terhadap bug timing).

**Pitfall PowerShell + Icarus** – `Set-Content` menulis UTF-8 BOM. BOM menyebabkan `iverilog` mengabaikan file secara diam-diam ("No top level modules"). Solusi: seluruh file `.sv` uji ditulis via **Python tanpa BOM**.

### 4. Hasil Full Rebuild (`--clean`)

- **Soal**: 156 | kebagian bug: 156 | tanpa bug: 0
- **Pasangan bug disimpan**: **737 berkas JSON**
- **Baseline**: `baseline LOLOS : 156/156`, `baseline dilewati : 0`
- **Discard**: `dibuang (LOLOS) : 118`, `dibuang (kompilasi) : 96`, `dibuang (timeout) : 1`, `dibuang (no result) : 0`
- **Waktu**: **6,3 menit**

**Sebaran per operator (737 pasangan):**
| Operator | Jumlah |
|---|---|
| `logic_invert` | 169 |
| `case_value` | 137 |
| `if_negate` | 131 |
| `cmp_flip` | 96 |
| `op_swap` | 94 |
| `posedge_to_negedge` | 75 |
| `width_truncate` | 17 |
| `nonblocking_to_blocking` | 7 |
| `paren_drop` | 4 |
| `sens_drop` | 4 |
| `initial_value` | 3 |
| `blocking_to_nonblocking` | 0 |

**Soal terpadat**: Prob141_count_clock (34), Prob155_lemmings4 (23), Prob156_review2015_fancytimer (23), Prob144_conwaylife (17), Prob113_2012_q1g (16).

### 5. Validasi Integritas

Dilakukan validasi menyeluruh terhadap 737 JSON:
- Semua punya `mismatches >= 1` dan `mismatches <= samples` (sesuai TB masing-masing, `samples` bervariasi 20–239)
- `reference` dan `testbench` eksis
- `buggy != fixed`
- Tidak ada record bermasalah: **0 bermasalah dari 737**

## Kendala & Penanganan

1. **Output ter-buffer pipe PowerShell** (`Select-Object -Last`) membuat progres terkesan "hang" saat build panjang → diatasi dengan flush print + logging ke file.
2. **Dedup nama file** sebelumnya menimpa beberapa mutan multi-baris → diperbaiki dengan suffix `__L{line}`.
3. **1 testbench rusak (Prob099)** terdeteksi saat validasi baseline → diperbaiki via `PORT_FIX` terpusat (tidak mengubah dataset asli).
4. **Observabilitas TB (Prob053)** membatasi jenis bug yang terdeteksi → ditemukan secara empiris dan ditangani dengan menambah `initial_value` (tetap menjaga filter `mismatches>=1`).

## Keputusan

- Tetap menggunakan filter keras: **hanya mutan dengan `mismatches >= 1`** yang disimpan (mencegah false positive).
- Menjaga penulisan file tanpa BOM untuk seluruh artefak uji (praktik penting untuk toolchain Icarus di Windows).
- Memperluas cakupan ke **semua 156 soal** (tercapai) alih-alih berhenti di 80–120 — hasilnya solid dan mempermudah evaluasi Agent A nanti (ground truth lebih merata).

## Status Akhir

**Minggu 2 SELESAI**. Dataset siap pakai: 737 pasangan tervalidasi, 156/156 soal, 0 error. Siap lanjut ke **Minggu 3 (Agent A – Localizer)**.