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
5. Rencana per fase ada di `Documentation/Week N/Rencana.md` dan hasilnya di
   `Pelaksanaan.md`. "Week N" = fase kerja, bukan minggu kalender.

## Teknis

- Python + Icarus Verilog 13.0 di `C:\msys64\ucrt64\bin\`. Tulis file `.sv`/`.v`
  lewat Python (tanpa BOM), jangan lewat `Set-Content` PowerShell.
- Yosys 0.66 (ekuivalensi formal, hakim akhir v3) juga di `C:\msys64\ucrt64\bin\`.
- Hasil run v3 hanya di `results/v3/`, wajib `FIXER_BACKEND=http`. Folder `results/` lain = arsip v1.
- Tes: `python -m pytest tests -q`
- Evaluasi Agent A: `python eval/localizer_eval.py`
- Pipeline: `python scripts/run_pipeline.py --pair <nama_pasangan>`
