> **ARSIP v1 (label 27 Nov 2026).** Dokumen fase v1 (Okt–Nov 2026), disimpan sebagai riwayat, bukan acuan. Scope, angka, dan status yang berlaku ada di `VERIFIX-FACTS.md`; rencana aktif di `VeriFix-Project-Details(new).md` (Blueprint v3).

# Week 2 - Rencana

**Periode**: Minggu 2 (8 jam per rencana timeline)
**Status**: Sebelum Pelaksanaan
**Tanggal Perencanaan**: 6 Oktober 2026 (berdasarkan diskusi setelah Minggu 1)

## Tujuan

Membangun **mesin suntik bug (bug injector)** yang bisa menghasilkan pasangan bug/fix tervalidasi untuk 156 soal VerilogEval, dengan cakupan operator yang relevan untuk gaya `assign` maupun `always`. Target awal: **80–120 pasangan bug tervalidasi**, dengan aspirasi **mencapai ≥ sebagian besar soal** (optimis menuju 156) bergantung hasil validasi.

## Scope Kerja

- Review temuan Minggu 1: kebutuhan mencakup pola `always @*`, `always @(posedge clk)`, `initial`, dan `case`.
- Desain operator mutasi awal (minimal 4–6) sesuai rencana: logic invert, bitwise/relational flip, nonblocking<->blocking, sensitif list drop, if-branch negate, case constant change, width truncation, dsb.
- Implementasi `src/inject.py` (engine mutasi berbasis AST/regex terarah + safety guard).
- Implementasi harness validasi `tools/build_dataset.py`: untuk tiap mutan yang dihasilkan, kompilasi dengan `iverilog -g2012`, simulasi, bandingkan dengan testbench (hitung mismatches). Hanya mutan dengan **mismatches >= 1** dan **lolos kompilasi** yang disimpan sebagai pasangan bug tervalidasi.
- Integrasi dengan `Dataset/patched` (testbench sudah kompatibel Icarus) dan `Dataset/Verilog-eval/*_ref.sv` sebagai basis.
- Validasi di subset 20 soal terlebih dahulu (cepat), lalu perluas ke 156 soal.
- Dokumentasi operator, kriteria validasi, dan artefak yang dihasilkan (`data/injected/*.json`).

## Langkah Kerja

1. **Analisis pola bug realistis** – Baca beberapa `_ref.sv` (assign, always kombinasional/sekuensial) untuk memahami struktur yang bisa dimutasi aman.
2. **Spesifikasi operator** – Definisikan minimal 4–6 operator dengan deskripsi, target (baris/ekspresi), precondition, dan contoh. Prioritaskan yang umum pada RTL kecil.
3. **Implementasi injector** – Bangun `src/inject.py` dengan fungsi terpisah per operator. Pertimbangkan guard: jangan ubah testbench, hindari sintaks invalid, hindari mengubah port/interface.
4. **Harness build** – Buat `tools/build_dataset.py`:
   - Ambil semua `*_ref.sv` di `Dataset/patched/` (atau mapping ke ref)
   - Generate kandidat bug
   - Validasi: `iverilog -g2012 buggy.sv testbench.sv` → OK, lalu `vvp a.out` → parse output `Mismatches: X in Y samples`
   - Simpan hanya jika `X >= 1`
5. **Validasi awal 20 soal** – Jalankan clean build subset. Cek rasio tervalidasi vs dibuang (LOLOS/mismatch==0, gagal kompilasi, timeout).
6. **Perluas ke 156 soal** – Jalankan full build (bisa bertahap). Catat waktu dan distribusi per operator.
7. **Verifikasi integritas** – Pastikan tiap JSON valid, path `reference/testbench/buggy/fixed` benar, `mismatches >=1`, `samples == 100` (konsisten dengan TB).

## Target

- [ ] `src/inject.py` terimplementasi dengan **≥4–6 operator** aktif.
- [ ] `tools/build_dataset.py` berfungsi (compile+simulate+filter).
- [ ] Minimal **80–120 pasangan bug tervalidasi** tersimpan di `data/injected/`.
- [ ] Cakupan meliputi gaya `assign` dan `always` (mencakup kasus Prob024/Prob027).
- [ ] Validasi lolos: tiap record punya `mismatches >= 1`, kompilasi OK, simulasi selesai.
- [ ] Baseline aman: reference tetap lolos (mismatch 0) saat diuji sendiri.

## Asumsi

- Testbench di `Dataset/patched/` sudah lolos GATE 1 dan konsisten.
- `iverilog -g2012` cukup untuk mutan yang dihasilkan.
- Modul umumnya kecil (VerilogEval) sehingga simulasi sangat cepat (< 1 detik per kasus).
- AST pyverilog bisa dipakai untuk mutasi yang lebih aman (opsional) atau kombinasi regex terarah + heuristik.

## Risiko & Mitigasi

| Risiko | Mitigasi |
|---|---|
| Mutan terlalu destruktif → gagal kompilasi | Batasi scope mutasi (hanya ekspresi/assignment tertentu), tambahkan guard. |
| Mutan "tidak terdeteksi" (mismatch 0) meski terlihat salah secara sintaks | Wajib filter `mismatches >= 1`. Jangan simpan. |
| Mutasi `always @(posedge clk)` merusak timing secara tidak bermakna | Fokus pada pola umum: blocking/nonblocking, sens list, nilai initial/state kecil. |
| Performa build (156 soal x banyak kandidat) lama | Validasi subset 20 dulu, parallel ringan, timeout per kasus (10–20s). |
| PowerShell buffering/IO saat pipe panjang | Tulis log ke file (`work/build_dataset.log`) dan flush print Python. |

## Batas Waktu

8 jam (sesuai alokasi Minggu 2).

## Kriteria Selesai

Tersedia ≥80 pasangan bug tervalidasi dengan distribusi masuk akal, seluruh tersimpan valid (JSON schema konsisten), dan dokumen operator tercatat.