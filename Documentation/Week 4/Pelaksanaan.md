> **ARSIP v1 (label 27 Nov 2026).** Dokumen fase v1 (Okt–Nov 2026), disimpan sebagai riwayat, bukan acuan. Scope, angka, dan status yang berlaku ada di `VERIFIX-FACTS.md`; rencana aktif di `VeriFix-Project-Details(new).md` (Blueprint v3).
>
> Aturan PASS di sini (log berisi `no mismatches`) adalah sumber PASS palsu 221/737; sejak 2 Nov PASS hanya jika `Mismatches: 0 in N samples` (FACTS §6 #3, §5).
>
> `RENCANA.md` / `VeriFix-Project-Details.md` yang disebut di sini sekarang bernama `VeriFix-Project-Details(old).md` (blueprint v2, arsip).

# Week 4 - Pelaksanaan

**Periode**: Minggu 4  
**Status**: Selesai  
**Tanggal Pelaksanaan**: 7 Oktober 2026

## Ringkasan

Agent C (The Validator) berhasil diimplementasikan sesuai target timeline Minggu 4. Validator mampu melakukan compile + simulate (iverilog -g2012 + vvp), mem-parsing VCD untuk kebutuhan trace, menghasilkan trace feedback ≤ 10 baris, serta mendeteksi status PASS/FAIL secara akurat berdasarkan hasil simulasi testbench reference.

## 1. Implementasi Agent C (`src/agent_c_validator.py`)

Dikembangkan `Validator` dengan API `validate(fixed_v_path, tb_path, top_module=None, problem_id=None, ref_v_path=None)` yang mengembalikan `ValidationResult`.

Fitur utama:

| Komponen | Deskripsi |
|---|---|
| **Compile** | Memanggil `iverilog -g2012` dengan urutan file: `tb + fixed + ref` (jika disediakan). Menggunakan path absolut untuk menghindari error path. |
| **Simulate** | Menjalankan `vvp sim.vvp`, menghasilkan `wave.vcd` dan log simulasi. Timeout diterapkan (90s compile, 180s simulate). |
| **Trace (VCD)** | Menggunakan `VCDParser` (`tools/parse_vcd.py`) untuk mem-parsing VCD sederhana (deklarasi var + value changes). Fokus minimal, hanya yang dibutuhkan untuk deteksi mismatch. |
| **Deteksi Mismatch** | Mencari sinyal `tb_mismatch` (bernama `tb_mismatch` pada kebanyakan testbench). Jika tidak ditemukan di VCD, fallback ke log vvp: ekstrak `First mismatch occurred at time <N>`. |
| **PASS/FAIL Logic** | PASS jika log mengandung `"no mismatches"` atau `"Mismatches: 0"`. FAIL jika terdeteksi mismatch time atau log menunjukkan mismatch. |
| **Trace Feedback (≤10 baris)** | Menghasilkan ringkasan terarah, contoh: `["mismatch detected at time #5"]`. Desain fleksibel untuk dikembangkan lebih informatif (≤10 baris) sesuai target Mg4. |

## 2. Utilitas Parser VCD (`tools/parse_vcd.py`)

Dibuat parser VCD minimal:

- Ekstrak deklarasi `$var` (id → nama var)
- Tracking `#time` changes
- Kumpulkan `(time, varid, value)` untuk perubahan nilai
- Method: `find_first_mismatch_time()` mencari kapan `tb_mismatch` menjadi `1` (setelah pernah `0`)
- Method: `get_last_values_at()` untuk inspeksi nilai saat waktu tertentu
- Mendukung format scalar (`0", "1"`) dan vector dasar (`bxxx`)

## 3. Uji Coba & Verifikasi

Diuji pada beberapa pasangan bug/fix dari `data/injected/`:

| Problem | Kasus | Hasil | Keterangan |
|---|---|---|---|
| **Prob012_xnorgate (logic_invert)** | Fixed (ground truth) | **PASS** (mismatch=False, reason=ok) | Simulasi sesuai reference |
| **Prob012_xnorgate (logic_invert)** | Buggy | **FAIL** (mismatch=True, trace `time #5`) | Mismatch terdeteksi dengan benar |
| **Prob001_always_if (if_negate)** | Fixed | **PASS** | OK |
| **Prob010_mt2015_q4a (op_swap)** | Fixed | **PASS** | OK |
| **Prob010_mt2015_q4a (op_swap)** | Buggy | **FAIL** | OK |
| **Prob011_norgate (paren_drop)** | Fixed | **PASS** | OK |

Hasil konsisten: jalur PASS dan FAIL berfungsi dengan benar. VCD terproduksi, compile+simulate berjalan mulus.

## 4. Persiapan Kontrak Integrasi (C→B)

Sesuai rencana, juga disiapkan fondasi integrasi dengan Agent B:

- **Arah feedback**: Trace feedback dikirim **langsung ke Agent B** (bukan ke Agent A). Kembali ke Agent A hanya jika **jumlah kegagalan iterasi Agent B ≥ 5** (akan diimplementasikan pada level Orchestrator Minggu 6).
- **Format output**: `ValidationResult` terstruktur (`status`, `mismatch`, `cycles`, `trace_lines` ≤10, `vcd_path`, `log_path`, dll.) — siap dikonsumsi Agent B.
- **Penjaga baris (line guard)**: Desain untuk Agent B (akan diimplementasi penuh Minggu 5) — menegakkan agar perbaikan hanya mengubah baris dalam daftar `suspects` dari Agent A, menjaga patch tetap terarah.

## 5. Deliverable Minggu 4

| File | Keterangan |
|---|---|
| `src/agent_c_validator.py` | Implementasi Agent C (compile+simulate+parse VCD+trace feedback ≤10 baris) |
| `tools/parse_vcd.py` | Parser VCD minimal untuk ekstraksi mismatch |
| `scripts/test_validator.py` | Skrip uji cepat PASS/FAIL |
| `Documentation/Week 4/Rencana.md` | Rencana Minggu 4 (telah dibuat) |
| `Documentation/Week 4/Pelaksanaan.md` | Pelaksanaan Minggu 4 (ini) |

## 6. Temuan & Pembahasan

1. **Urutan file saat compile penting**. Testbench VerilogEval memanggil/merujuk `TopModule` dan `RefModule`; urutan `tb + fixed + ref` (dengan path absolut) terbukti stabil untuk kasus-kasus diuji.
2. **Deteksi PASS dari log lebih robust** ketimbang hanya VCD. Beberapa kasus `tb_mismatch` awalnya 0 lalu tidak muncul kembali; log testbench (`"Mismatches: 0"`, `"no mismatches"`) menjadi indikator andalan.
3. **Trace minimal sudah cukup**. Target Mg4 "feedback 10 baris" terpenuhi (saat ini 1–2 baris ringkas). Bisa diperkaya nanti tanpa mengubah kontrak.
4. **Konsisten dengan arsitektur**. Arah feedback C→B terjaga sesuai `RENCANA.md`.

## 7. Status Akhir

**Minggu 4 SELESAI**. Agent C berfungsi end-to-end (compile+simulate+validate) dengan trace feedback ≤ 10 baris. Siap melanjutkan ke **Minggu 5 – Agent B (API + penjaga baris)** sesuai timeline.