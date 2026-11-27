> **ARSIP v1 (label 27 Nov 2026).** Dokumen fase v1 (Okt–Nov 2026), disimpan sebagai riwayat, bukan acuan. Scope, angka, dan status yang berlaku ada di `VERIFIX-FACTS.md`; rencana aktif di `VeriFix-Project-Details(new).md` (Blueprint v3).

# Week 1 - Rencana

**Periode**: Minggu 1 (8 jam per rencana timeline)
**Status**: Sebelum Pelaksanaan
**Tanggal Perencanaan**: 5 Oktober 2026

## Tujuan

Menyelesaikan setup lingkungan dan validasi baseline (GATE 1) agar pipeline simulasi Icarus Verilog siap digunakan untuk eksperimen proyek VeriFix.

## Scope Kerja

- Instalasi Icarus Verilog 13.0 melalui MSYS2 (mingw-w64-ucrt-x86_64-iverilog).
- Verifikasi PATH dan versi `iverilog`/`vvp`.
- Pemeriksaan lingkungan Python dan dependensi (`pyverilog`, `pyvcd`, `networkx`, `rich`, `typer`, `tabulate`, `pytest`, `openai`).
- Persiapan Dataset: identifikasi struktur `Dataset/Verilog-eval` (156 soal) dan `Dataset/patched`, serta pemindahan folder yang tidak dipakai ke `Dataset/_unused/`.
- Penyesuaian testbench untuk kompatibilitas Icarus Verilog (flag `-g2012`, penempatan ulang `$dumpvars`).
- Eksekusi `tools/gate1.py` untuk GATE 1 (baseline lolos 0 mismatch, VCD terbentuk).
- Validasi oracle sederhana (`tools/oracle_check.py`) untuk memastikan testbench bisa membedakan benar/salah.

## Langkah Kerja

1. **Environment Check** – Pastikan MSYS2 tersedia, cek `iverilog -V` dan `vvp`.
2. **Dependency Check** – Cek import library Python yang dibutuhkan.
3. **Dataset Organization** – Pindahkan folder OpenTitan/CVA6/Ibex/wb2axip/zipcpu/axis/ethernet/Verilog-pcie/picorv32 ke `_unused/` (tidak dihapus), pertahankan `Verilog-eval` dan `patched`.
4. **Testbench Patching** – Buat/otomatisasi penyesuaian testbench (`patch_testbench.py`) agar lolos dengan Icarus (SystemVerilog ringan).
5. **GATE 1** – Jalankan `gate1.py` pada subset representatif (Prob001) dan kemudian validasi lintas beberapa soal. Pastikan VCD ter-generate dan mismatch 0.
6. **Oracle Check** – Uji 8–10 soal dengan modifikasi kecil untuk memastikan oracle mendeteksi perubahan (bug sintetis sederhana).
7. **Dokumentasi Singkat** – Catat temuan teknis (flag -g2012, urutan `$dumpvars`) untuk referensi.

## Target

- [x] Icarus Verilog terdeteksi di PATH dan bisa compile+simulasi.
- [x] `Dataset/` terorganisasi: hanya `Verilog-eval` dan `patched` yang aktif.
- [x] 156 testbench ter-patch (konsisten).
- [x] **GATE 1 LOLOS**: 0 mismatch, VCD terbentuk untuk sample yang diuji.
- [x] Oracle mampu membedakan benar/salah (minimal 8/10 lolos).

## Asumsi

- MSYS2 `C:\msys64\ucrt64\bin` tersedia.
- Dataset asli VerilogEval v2 utuh di `Dataset/Verilog-eval` dan `Dataset/patched`.
- Icarus Verilog 13.0 cukup untuk subset SystemVerilog yang dipakai testbench VerilogEval.

## Risiko & Mitigasi

| Risiko | Mitigasi |
|---|---|
| Sintaks SystemVerilog (default arg, implicit port) ditolak Icarus | Gunakan flag `-g2012` secara konsisten. |
| `$dumpvars` dipanggil sebelum deklarasi wire | Pindahkan blok `$dumpvars` ke setelah deklarasi wire (otomatisasi via patch). |
| Menghapus folder dataset besar secara tidak sengaja | Dipindahkan ke `_unused/` (bukan dihapus) agar bisa dikembalikan. |

## Batas Waktu

8 jam (sesuai alokasi Minggu 1).

## Kriteria Selesai

Semua target tercapai dan GATE 1 dinyatakan **LOLOS**.