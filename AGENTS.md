# Instruksi untuk AI assistant (opencode, Claude, dll.)

1. **Baca `VERIFIX-FACTS.md` dulu** sebelum menjawab pertanyaan apa pun tentang
   proyek ini, menulis laporan, atau membuat slide. Itu satu-satunya sumber
   kebenaran untuk scope, arsitektur, angka, dan status.
2. **Rencana aktif** sejak 25 Nov 2026 adalah `VeriFix-Project-Details(new).md`
   (Blueprint v3). Angka hasil tetap dari `VERIFIX-FACTS.md`; angka paper di
   blueprint berasal dari ringkasan AI dan harus dicek ke PDF sebelum dikutip.
   **Jangan pakai** `VeriFix-Project-Details(old).md` (blueprint v2) atau bagian
   "relevansi" di `NotebookLMRangkumPaper.md` untuk menentukan scope. Isinya
   (Llama 3.1 8B, LoRA, Verilator, Docker, HDL-FixBench sebagai benchmark)
   **sudah tidak berlaku**.
3. Jangan mengutip angka dari laporan lama tanpa mencocokkannya dengan
   `VERIFIX-FACTS.md` §5. Kalau perlu angka baru, jalankan perintah yang
   tertulis di kolom "Cara cek", lalu perbarui `VERIFIX-FACTS.md`.
4. Kalau pekerjaan kamu mengubah fakta (angka, status fase, keputusan scope),
   **perbarui `VERIFIX-FACTS.md` di akhir pekerjaan** dan tulis tanggalnya.
5. Fase aktif (v3) ada di `Documentation/F1/` … `Documentation/F7/`: `Rencana.md` = aturan yang
   di-commit **sebelum** run, `Pelaksanaan.md` = hasil. `Documentation/Week 1–8/` = fase v1 (arsip);
   "Week N" = fase kerja, bukan minggu kalender. Dokumen yang diawali `> **ARSIP` atau `> **USANG`
   tidak boleh dipakai sebagai acuan; baca labelnya.

## Peta dokumen (cek dulu sebelum membuat file .md baru)

Kalau topiknya sudah ada di tabel ini, **tambahkan ke file itu**, jangan membuat file baru.
File baru hanya untuk fase atau eksperimen baru, dan barisnya ditambahkan ke tabel ini.

| Topik | File |
|---|---|
| Fakta, angka, status fase | `VERIFIX-FACTS.md` |
| Rencana v3 (desain, metrik, F0–F7) | `VeriFix-Project-Details(new).md` |
| Aturan dan hasil per fase v3 | `Documentation/F<N>/Rencana.md`, `Pelaksanaan.md` |
| Kutipan paper yang boleh dipakai | `Documentation/F7/Kutipan.md` |
| Laporan semester 1 (English) | `Documentation/F7/Report-Semester1-draft.md`; tabel dan grafik di `Documentation/F7/tables/`, `figures/` dibuat oleh `scripts/f7_tables.py`, `scripts/f7_figures.py` (jangan diedit tangan) |
| Bahan slide | `Documentation/Presentasi-Poin.md` |
| Ringkasan presentasi sem-1 (dataset, pipeline, grafik K0–K4, contoh kasus) | `Documentation/README.md`; grafik dari `scripts/readme_k_chart.py` |
| Bank tanya-jawab sidang | `Documentation/QA-Dospem.md` |
| DGX (setup, cara pakai, insiden) | `Documentation/DGX/Pelaksanaan.md` |
| Arti tiap folder hasil | `results/README.md` |
| Arsip v1 (riwayat, bukan acuan) | `Documentation/Week 1–8/`, `Documentation/Perbaikan Validitas/`, `Documentation/Audit Pra-GATE 2/`, `VeriFix-Project-Details(old).md`, `NotebookLMRangkumPaper.md` |

## Jangan disentuh

- **File beku, termasuk komentarnya.** Mengubahnya membatalkan angka F3/F6:
  `src/agent_a_v3.py`, `src/agent_b_v3.py`, `src/agent_b_fixer.py`, `src/repair_v3.py`,
  `src/edit_format.py`, `src/agent_c_validator.py`, `src/orchestrator.py`, `src/spec.py`,
  `src/final_judge.py`, `tools/stitch.py`, `eval/agent_a_v3_freeze.json`, `eval/f6_benchmark_sha256.json`.
  `tests/test_agent_a_v3.py` gagal kalau `src/agent_a_v3.py` atau `tools/stitch.py` berubah.
- **Isi `Documentation/F1–F6/*Rencana.md`** (pra-registrasi, dikutip lewat hash commit) dan isi badan
  Blueprint v3 (dikutip per §).
- **Jangan memindah atau mengganti nama dokumen**, dan jangan mengubah nomor bagian FACTS (§5, §6d, …).
  Path dan nomor itu dikutip oleh FACTS, kode (termasuk file beku), `results/README.md`, dan skrip
  (`Documentation/Perbaikan Validitas/gambar/buat_gambar.py` mencari root dengan `parents[3]`).
  Untuk menandai dokumen usang: tambahkan label di baris pertama, jangan pindahkan.
- `results/phase8/`: jangan `--resume`.

## Teknis

- Python + Icarus Verilog 13.0 di `C:\msys64\ucrt64\bin\`. Tulis file `.sv`/`.v`
  lewat Python (tanpa BOM), jangan lewat `Set-Content` PowerShell.
- Yosys 0.66 (ekuivalensi formal, hakim akhir v3) juga di `C:\msys64\ucrt64\bin\`.
- Hasil run v3 hanya di `results/v3/`, wajib `FIXER_BACKEND=http`. Folder `results/` lain = arsip v1.
- Tes: `python -m pytest tests -q`
- Run v3 (K0–K4): `python scripts/run_f1.py --pairs-file <eval/...txt> --out results/v3/<nama>`.
  Variabel env ada di docstring `scripts/run_f1.py`. Tunnel ke DGX dibuka oleh user.
- Evaluasi Agent A v3: `python eval/agent_a_v3_eval.py eval --tier X400 --split dev`
  (heldout sudah dijalankan sekali dan dibekukan).
- Alat v1 (arsip, bukan untuk run baru): `scripts/run_pipeline.py`, `eval/localizer_eval.py`.
- DGX adalah mesin bersama: wajib batas memori per proses (`ulimit -v`), worker sedikit,
  `nice -n 19`, dan `pkill -x` (bukan `pkill -f`). Contoh: `tools/dgx/robust_run.sh`.
  Kunci SSH dimuat oleh user. Rincian: `Documentation/DGX/Pelaksanaan.md`.
