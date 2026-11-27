> **ARSIP v1 (label 27 Nov 2026).** Dokumen fase v1 (Okt–Nov 2026), disimpan sebagai riwayat, bukan acuan. Scope, angka, dan status yang berlaku ada di `VERIFIX-FACTS.md`; rencana aktif di `VeriFix-Project-Details(new).md` (Blueprint v3).

# Week 1 - Pelaksanaan

**Periode**: Minggu 1
**Status**: Selesai
**Tanggal Pelaksanaan**: 5 Oktober 2026

## Ringkasan

Minggu 1 berhasil menyelesaikan setup lingkungan, reorganisasi dataset, penyesuaian testbench untuk Icarus Verilog, dan lolosnya **GATE 1**. Semua target tercapai sesuai Rencana.md.

## Pekerjaan yang Dikerjakan

### 1. Verifikasi Lingkungan
- Diperiksa keberadaan MSYS2 dan path `C:\msys64\ucrt64\bin`.
- Dikonfirmasi instalasi **Icarus Verilog 13.0** (`iverilog -V`, `vvp`).
- Diperiksa dependensi Python: `pyverilog`, `pyvcd`, `networkx`, `rich`, `typer`, `tabulate`, `pytest`, `openai` tersedia dan ter-import dengan baik.

### 2. Reorganisasi Dataset
- Folder besar yang tidak relevan untuk target VerilogEval dipindahkan ke `Dataset/_unused/` (bukan dihapus): OpenTitan, CVA6, Ibex, zipcpu, wb2axip, Verilog-pcie, axis, ethernet, picorv32.
- Dipertahankan folder aktif: `Dataset/Verilog-eval/` (156 soal) dan `Dataset/patched/` (testbench ter-patch).
- Keputusan ini mencerminkan temuan: dataset besar tersebut sulit dikompilasi Icarus dan tidak menyediakan pasangan bug terlabel terstruktur seperti VerilogEval.

### 3. Penyesuaian Testbench untuk Icarus Verilog (`tools/patch_testbench.py`)
Ditemukan dua penyesuaian wajib agar testbench VerilogEval kompatibel dengan Icarus 13.0:

1. **Flag `-g2012`** – Testbench memakai sintaks SystemVerilog ringan (default argument task, implicit named port connection). Tanpa flag ini Icarus menolak ~24 baris.
2. **Pemindahan blok `$dumpvars`** – `$dumpvars` semula dipanggil sebelum deklarasi `wire tb_mismatch` (baris 72 vs 77). Icarus mensyaratkan deklarasi sebelum pemakaian, Verilator lebih permisif. Solusi: memindahkan `initial begin $dumpfile ... $dumpvars ... end` ke atas blok `final begin`.

Penyesuaian ini diotomatisasi ke **156 testbench** tanpa menyentuh berkas asli di `Verilog-eval/`.

### 4. GATE 1 (`tools/gate1.py`)
- Dijalankan validasi baseline: simulasi beberapa soal representatif dengan reference (`_ref.sv`) vs reference (self-consistency).
- **Hasil**: GATE 1 **LOLOS**. 0 mismatch, VCD berhasil terbentuk untuk sample yang diuji (219 sampel terverifikasi pada run GATE 1).

### 5. Oracle Check (`tools/oracle_check.py`)
- Dilakukan pengujian sederhana: suntik perubahan kecil pada kandidat untuk memastikan testbench bisa mendeteksi benar/salah.
- **Hasil**: **8 dari 10 soal** terdeteksi benar sebagai berbeda (oracle bekerja sesuai ekspektasi). Dua kasus yang tidak terdeteksi pada uji awal (Prob024_hadd, Prob027_fadd) menggunakan gaya `always @*` (bukan hanya `assign`). Temuan ini dicatat dan menjadi justifikasi bahwa mesin suntik bug minggu 2 harus mencakup **gaya `assign` dan `always`**.

## Hasil

| Item | Status | Catatan |
|---|---|---|
| Icarus Verilog | Lolos | iverilog/vvp terdeteksi, compile+sim OK |
| Reorganisasi Dataset | Selesai | 9 folder dipindahkan ke `_unused/` |
| Patch 156 testbench | Selesai | Otomatis, idempotent |
| **GATE 1** | **LOLOS** | 0 mismatch, VCD terbentuk |
| Oracle Check | OK (8/10) | Gap teridentifikasi untuk kasus `always @*` |

## Temuan Penting

1. **Perbedaan Icarus vs Verilator** dalam urutan deklarasi – penting untuk kompatibilitas lintas-simulator (kita pakai Icarus).
2. **Subset SystemVerilog** pada testbench VerilogEval butuh `-g2012`.
3. **Cakupan gaya kode**: oracle berbasis assign saja belum cukup untuk modul kombinasi yang ditulis dengan `always @*` (Prob024, Prob027). Ini menjadi input berharga untuk perencanaan Minggu 2.

## Kendala & Penanganan

Tidak ada kendala signifikan. Penyesuaian teknis (dumpvars + -g2012) berhasil diotomatisasi dengan bersih.

## Keputusan

- Gunakan penyesuaian patch terpusat (`tools/patch_testbench.py`) agar tidak mengotori dataset asli.
- Catat gap gaya kode (`assign` vs `always`) sebagai kebutuhan eksplisit Minggu 2 (mesin suntik bug harus mendukung kedua gaya).

## Status Akhir

**Minggu 1 SELESAI**. Semua deliverable tercapai. Siap lanjut ke Minggu 2.