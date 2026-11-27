> **ARSIP v1 (label 27 Nov 2026).** Dokumen fase v1 (Okt–Nov 2026), disimpan sebagai riwayat, bukan acuan. Scope, angka, dan status yang berlaku ada di `VERIFIX-FACTS.md`; rencana aktif di `VeriFix-Project-Details(new).md` (Blueprint v3).
>
> `RENCANA.md` / `VeriFix-Project-Details.md` yang disebut di sini sekarang bernama `VeriFix-Project-Details(old).md` (blueprint v2, arsip).

# Week 4 - Rencana

**Periode**: Minggu 4  
**Status**: Rencana (belum dilaksanakan)  
**Target Penyelesaian**: Sesuai timeline proyek (8 jam)

## 1. Tujuan

Membangun **Agent C (The Validator)** dan mempersiapkan fondasi awal **Agent B (The Fixer)** sesuai dengan timeline pada `RENCANA.md`. Fokus utama adalah mengimplementasikan jalur validasi fungsional (`compile + simulate + compare output dengan testbench reference`), kemampuan membaca dan memanfaatkan `trace` (VCD) sebagai feedback terarah, serta menegakkan mekanisme iterasi `fix → validate` dengan arah umpan balik sesuai arsitektur yang telah dirancang.

## 2. Landasan Konsep

Landasan konsep diambil dari `RENCANA.md`, terutama terkait arsitektur pipeline dan target minggu ke-4.

Berdasarkan `RENCANA.md` (§8 Timeline):

- **Minggu 4 (8 jam)**: *"Agent C (simulasi + parse VCD + feedback 10 baris)"*
- **Minggu 5 (8 jam)**: *"Agent B (API + penjaga baris)"*
- **Minggu 6 (8 jam)**: *"Orchestrator + rollback + batas keras"*
- **Minggu 7 (8 jam)**: *"Pipeline jalan sendiri di 30 soal – GATE 2"*

Prinsip arsitektur yang relevan (§9, §8):

- **Iterasi `fix → validate`**: Satu siklus perbaiki lalu cek. Iteration counter di-reset jika Agent A di-invoke ulang.
- **Arah feedback**: Agent C mengirim **trace feedback langsung ke Agent B** (bukan ke Agent A). Agent C hanya kembali ke Agent A apabila **Agent B gagal ≥ 5 iterasi** (indikasi lokalisasi awal salah).
- **Testbench wajib**: Validasi bergantung pada testbench reference (executable verification). Spec bersifat opsional.
- **Patch terarah (surgical)**: Sesuai temuan HDL-FixBench, keberhasilan berkorelasi dengan patch yang kecil dan terarah — mendukung prinsip lokalisasi dulu, ubah sedikit.
- **Jangan pernah curang**: Mekanisme perlindungan (hash testbench) akan dipertahankan dan tidak dikurangi (§8: "Kunci testbench (hash)" tidak boleh dipotong).

## 3. Ruang Lingkup Pekerjaan Minggu 4

Minggu ini difokuskan pada implementasi **Agent C** terlebih dahulu sesuai target timeline. Agent B akan dipersiapkan secara minimal (interface/input contract) agar siap diimplementasikan penuh di Minggu 5.

### 3.1 Agent C – The Validator (`src/agent_c_validator.py`)

Agent C bertugas melakukan validasi fungsional hasil perbaikan dari Agent B dengan langkah-langkah sebagai berikut:

| Komponen | Rincian Pekerjaan |
|---|---|
| **1. Compile** | Memanggil `iverilog` dengan flag `-g2012` (sesuai temuan GATE 1, RENCANA.md §15) untuk mengompilasi `fixed.v` bersama testbench yang telah dipatch. |
| **2. Simulate** | Menjalankan `vvp` untuk menghasilkan simulasi dan VCD. |
| **3. Trace (VCD)** | Menghasilkan dan memanfaatkan VCD (Value Change Dump) sebagai rekaman perubahan nilai sinyal selama simulasi. |
| **4. Parse VCD** | Mengimplementasikan parser VCD sederhana untuk mengekstrak perubahan sinyal yang relevan (output/oracle dan sinyal terkait). |
| **5. Compare vs Reference** | Membandingkan hasil simulasi terhadap testbench reference (self-checking testbench VerilogEval). |
| **6. Generate Trace Feedback (≤ 10 baris)** | Merangkum temuan berbasis trace menjadi umpan balik terarah (≤ 10 baris) untuk dikirim langsung ke Agent B. Fokus pada "apa yang salah secara perilaku" (cycle-level bila terdeteksi). |
| **7. Decision & Exit Criteria** | Mengembalikan status: `PASS` atau `FAIL` (dengan trace feedback). |

### 3.2 Interface & Kontrak dengan Agent B

| Aspek | Spesifikasi |
|---|---|
| **Input Agent C** | Path `fixed.v`, path testbench (patched), nama/top module, dan konteks (problem id). |
| **Output Agent C** | `{status: "PASS"|"FAIL", mismatch: bool, cycles?: int, trace_lines: List[str] (<=10), vcd_path?: str, log_path?: str}` |
| **Feedback direction** | Trace feedback dikirim **ke Agent B**. Tidak mengirim balik ke Agent A di jalur normal. Kembali ke Agent A hanya jika **jumlah kegagalan iterasi Agent B ≥ 5** (akan diimplementasikan di Orchestrator Minggu 6). |
| **Iteration contract** | Satu siklus `fix → validate`. Counter iterasi di-reset apabila Agent A di-invoke ulang (dipegang Orchestrator). |

### 3.3 Persiapan Agent B (Minimal untuk Minggu 4)

- Mendefinisikan struktur input Agent B (menerima `suspects` dari Agent A + `trace_feedback` dari Agent C).
- Merancang skema **penjaga baris (line guard)** (§12 Glosarium) untuk menjaga patch tetap terarah dan tidak mengubah baris di luar daftar curiga.
- Menentukan format payload C→B (trace ≤ 10 baris) agar ringkas dan actionable.

## 4. Deliverable Minggu 4

| File/Artefak | Deskripsi |
|---|---|
| `src/agent_c_validator.py` | Implementasi Agent C: compile (iverilog -g2012), simulate (vvp), parse VCD sederhana, generate trace feedback ≤ 10 baris, API `validate(...)`. |
| `tools/parse_vcd.py` | Utilitas parser VCD minimal (bisa juga di-inline). |
| `scripts/test_validator.py` | Skrip uji cepat pada 1–2 pasangan (fixed vs buggy) untuk verifikasi jalur PASS/FAIL. |
| `work/validator_test_*.log` | Log uji coba tersimpan di `work/`. |
| `Documentation/Week 4/Pelaksanaan.md` | Akan diisi setelah pelaksanaan. |

## 5. Metode Pelaksanaan

| Tahap | Aktivitas | Estimasi Jam |
|---|---|---|
| **1. Eksplorasi & riset kebutuhan** | Membaca `RENCANA.md` §8 (Mg4), §15 (GATE 1), struktur folder §10, mengamati testbench VerilogEval (patched). | 0,5 jam |
| **2. Desain kontrak C→B** | Merancang format trace feedback (≤10 baris), output, arah feedback (C→B, ≥5 iterasi ke A). | 0,5 jam |
| **3. Implementasi compile+simulate** | Wrapper `iverilog -g2012` dan `vvp` dengan penanganan error/log terpisah. | 2,0 jam |
| **4. Implementasi parse VCD** | Parser VCD minimal untuk ekstraksi sinyal relevan/oracle dan waktu mismatch. | 2,5 jam |
| **5. Trace feedback generator (≤10 baris)** | Merangkum hasil menjadi umpan balik terarah ≤10 baris (cycle-level bila memungkinkan). | 2,0 jam |
| **6. Uji coba & validasi awal** | Uji pada 1–2 contoh (ground truth fixed vs buggy). Verifikasi PASS/FAIL, VCD terbentuk, trace ≤10 baris. | 2,0 jam |
| **7. Dokumentasi & finalisasi** | Menyiapkan deliverable & konsistensi dengan `RENCANA.md`. | 1,0 jam |
| **Total** | | **~8,0 jam** |

## 6. Target yang Ingin Dicapai

| Target | Nilai yang Dituju | Keterangan |
|---|---|---|
| **Agent C berfungsi (end-to-end)** | PASS/FAIL terdeteksi benar | Minimal teruji pada 1–2 pasangan (fixed vs buggy). |
| **VCD terproduksi** | 100% saat simulasi berjalan | Sesuai kebutuhan trace. |
| **Trace feedback** | ≤ 10 baris (sesuai target Mg4) | Ringkas, terarah, actionable untuk Agent B. |
| **Konsistensi arsitektur** | Sesuai RENCANA.md | Arah feedback C→B terjaga. |
| **Tidak mengubah berkas selain yang diperlukan** | 100% | Hash testbench tetap terjaga. |

## 7. Risiko & Mitigasi

| Risiko | Kemungkinan | Mitigasi |
|---|---|---|
| **Parser VCD terlalu kompleks** | Sedang | Parser minimal, hanya bagian yang dibutuhkan. |
| **Trace feedback terlalu panjang (>10 baris)** | Rendah–Sedang | Hard cap ≤10 baris, prioritas waktu mismatch + sinyal kunci. |
| **Kompatibilitas format VCD Icarus** | Rendah | Uji pada sampel yang dihasilkan Icarus 13.0. |
| **Error handling kurang informatif** | Rendah | Log terpisah ke `work/*.log`. |
| **Scope creep ke Agent B** | Rendah | Fokus Agent C. Persiapan Agent B hanya kontrak/desain. |

## 8. Referensi

- `RENCANA.md` – §7 Target Angka, §8 Timeline, §9 Alasan Arsitektur, §10 Struktur Folder, §11 Risiko, §12 Glosarium, §15 Catatan Teknis GATE 1.
- `Documentation/Week 1/Rencana.md`, `Pelaksanaan.md` – pola dokumentasi mingguan.
- `Documentation/Week 2/Rencana.md`, `Pelaksanaan.md` – konsistensi format.
- `Documentation/Week 3/Rencana.md`, `Pelaksanaan.md` – baseline Agent A.

## Status Akhir Rencana Minggu 4

**Rencana Minggu 4 siap dilaksanakan.** Fokus utama: menyelesaikan **Agent C (Validator)** dengan kemampuan `simulasi + parse VCD + trace feedback ≤ 10 baris` sesuai target timeline Minggu 4, sembari menyiapkan kontrak integrasi dengan Agent B untuk kelanjutan di Minggu 5.