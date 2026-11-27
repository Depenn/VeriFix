# F7: Verifikasi kutipan paper (blueprint §8 aturan 7)

- Dicek 27 November 2026 ke PDF asli. PDF tersimpan di `../papers/` (di luar repo), dengan indeks sumber di `../papers/SOURCES.md`.
- **Hanya angka di tabel "Terverifikasi" yang boleh dikutip di laporan dan slide.**
- Daftar tautan berasal dari user (dibuat NotebookLM). Judul setiap PDF dicek setelah diunduh.

## Terverifikasi

| Paper | Klaim yang boleh dikutip | Lokasi di PDF |
|---|---|---|
| **ARSP** (arXiv 2508.16517) | 142 dari 145 bug (97,93%) sepenuhnya berada di dalam satu fragmen semantik. Bug berasal dari 42 modul: benchmark MEIC + dataset industri privat (bukan semuanya bug nyata). Fragmen: median 34 baris, rata-rata 28,3, persentil-90 51 baris. Rata-rata satu fragmen = 14,6% modul | bagian studi bug (dekat Gambar 3) |
| **ChipV-RTL** (arXiv 2602.00704; di ringkasan disebut "LocalV") | Lokalitas informasi memangkas konteks yang dibutuhkan **70,8% (RTL Agent), 54,8% (Merger Agent), 61,6% (Debugger Agent)** di REALBENCH | Figure 8 + teks, hlm. 9 |
| **CirFix** (ASPLOS 2022, DOI **10.1145/3503222.3507763**) | 32 skenario cacat. Perbaikan *plausible* 21/32, *correct* 16/32. Cacat ditanam oleh tiga ahli hardware. Proyek: 6 dari mata kuliah VLSI + 5 dari OpenCores (11). Simulator: Synopsys VCS | abstrak; Tabel 2 (proyek), Tabel 3 (cacat), bagian evaluasi |

## Koreksi terhadap dokumen lama

| Klaim lama | Faktanya | Di mana |
|---|---|---|
| "LocalV melaporkan 60–70%" (pengurangan token) | 54,8–70,8% konteks, tergantung agent (Figure 8). Judul arXiv-nya ChipV-RTL | blueprint §3 RQ4. Tidak diubah di blueprint; laporan memakai angka ini |
| DOI CirFix `10.1145/3503222.3507727` (daftar NotebookLM) | `10.1145/3503222.3507763` (tercetak di PDF, sama dengan DBLP) | daftar tautan user |
| "HDL-FixBench: terbaik 40,3%, 57 bug" | **Paper tidak ditemukan** (blueprint D7, 24 Nov). Dihapus dari `Presentasi-Poin.md`, `QA-Dospem.md`, FACTS (27 Nov) dan diganti CirFix/ARSP yang terverifikasi | slide 2, QA #1/#6/#15, FACTS §2/§3/§8 |

## Belum diverifikasi (jangan kutip angkanya sampai PDF ada)

- HWE-Bench (arXiv 2604.14709), RTL-Repair (ASPLOS 2024), "What Do RTL Repair Benchmarks Actually Measure?" (arXiv 2610.28595). Ketiganya disebut di blueprint, tapi tidak ada di daftar PDF user.
- Klaim kualitatif "tangga model murah → kuat (AutoChip, C2HLSC)" (blueprint §4.4). Cek sebelum dipakai.
- Paper lain di daftar (AutoVeriFix, AutoChip, ChipSeek, DeepRTL, EARL, HiVeGen, VeriPrefer, LLM4SecHW, QiMeng, REvolution, RTLRepoCoder, VFlow, VeriOpt, VeriRAG, VeriReason, C2HLSC, HLS-Eval, SAGE-HLS): PDF sudah ada dan judulnya cocok. Angka dari masing-masing paper dicek saat akan dikutip.

## Catatan cara cek

- Teks diekstrak dengan `pdftotext -layout`. Di PDF dua kolom, kalimat bisa terpotong. Contohnya angka ChipV-RTL tidak ketemu lewat `grep` dan baru terlihat setelah halamannya dirender.
- **Angka yang tidak ketemu lewat pencarian teks harus dicek visual sebelum dinyatakan tidak ada.**
