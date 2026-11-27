# F7: Laporan dan demo (rencana)

Ditulis 27 November 2026, setelah F6 selesai dan sebelum laporan atau demo dibuat.

## Timeline proyek (koreksi dari user, 27 Nov)

- Proyek berlangsung **dua semester**. Posisi sekarang: semester 1, setelah midterm, menjelang final term.
- Proyek **tidak harus selesai** di final term semester 1.
- **Demo:** final term semester 2, ±awal Juni 2027.
- Proyek sebaiknya selesai ±Mei 2027 untuk persiapan presentasi final dan demo real-time.
- Perkiraan lama "selesai ±20 Des 2026" (FACTS §7) **tidak berlaku lagi**.

Karena itu F7 dibagi dua.

| Bagian | Isi | Tenggat |
|---|---|---|
| **F7a** | Laporan + slide **semester 1** (English, format bebas): hasil F0–F6 | final term semester 1 (±20 Des 2026) |
| **F7b** | Demo FPGA rem darurat (sebelum vs sesudah VeriFix) + laporan dan slide final | semester 2: selesai ±Mei 2027, demo ±awal Juni 2027 |

Pekerjaan riset semester 2 (Horizon 2 blueprint §12, atau perluasan F6) **belum diputuskan**. Ini keputusan user, dibahas setelah F7a. Ini juga menentukan apakah angka F6 tetap menjadi angka final atau ada eksperimen lanjutan.

## F7a: laporan dan slide semester 1

**Keputusan user:** laporan tertulis + slide, **English**, format bebas.

### Aturan

- Setiap angka berasal dari berkas hasil lewat skrip, dengan perintah reproduksinya tertulis di lampiran. Tidak ada angka yang disalin tangan (blueprint §8 aturan 6).
- Angka mengikuti `VERIFIX-FACTS.md`. Angka F6 resmi = `results/v3/f6_*/f6_report.json`.
- Uji ketahanan hakim (tanpa batas waktu dinding) dilaporkan **terpisah** sebagai analisis ketahanan (keputusan user 27 Nov).
- **Kutipan paper:** aturan §8 no. 7 mewajibkan setiap kutipan dicek ke PDF asli. Saat ini di laptop hanya ada ringkasan markdown (`AI for Hardware (markdown)/`). PDF diunduh dari sumber publik (arXiv dll.) dan setiap angka yang dikutip dicocokkan. Paper yang PDF-nya tidak bisa didapat tidak dikutip dengan angka.
- Bahasa klaim mengikuti F6 Pelaksanaan:
  - K3 vs K1: "tidak terdeteksi", bukan "terbukti nol".
  - K4 vs K1: "arah konsisten, signifikan di satu tier, tidak lolos koreksi".
- Hasil negatif tetap ditulis. Tesis blueprint §3 ("lokalisasi berbasis bukti mengembalikan kemampuan") **tidak didukung** oleh K3. Yang didukung secara lemah adalah nilai lokasi yang benar (K4).

### Jawaban RQ (blueprint §3) yang akan dilaporkan

| RQ | Sumber | Status |
|---|---|---|
| RQ1 kurva dilusi | F6 Inti, kurva K0/K1/K3/K4 × S/X150/X400 | ada. Prediksi "selisih ≥15 poin di 400 baris" untuk K3 **salah** (+2,5); untuk K4 +12,5 |
| RQ2 lokalisasi vs regex, operator baru | F3 heldout + top-1 di F6 (Inti 24/40, Tier O 12/30, Tier R 14/16) | ada. Prediksi "berbasis-bukti tidak jatuh di operator baru" **sebagian salah** |
| RQ3 lolos-palsu | F6: 5/402 PASS + uji ketahanan | ada, ditambah uji ketahanan |
| RQ4 biaya | token, jawaban, detik dari `f6_report.json` | ada. Prediksi "token masuk turun ≥50% di tier panjang" diperiksa dari angka F6 (K3 tidak lebih hemat karena prompt tetap seluruh modul, keputusan F4) |

### Grafik (dibuat skrip `scripts/f7_figures.py`, dari `f6_report.json`)

1. **Kurva dilusi** (grafik utama): % benar vs tier (S, X150, X400), satu garis per kondisi, dengan selang Wilson.
2. Selisih K3−K1 dan K4−K1 per tier, dengan selang bootstrap klaster.
3. Lokalisasi Agent A: top-1 memuat bug (Inti, Tier O, Tier R) + hasil heldout F3 vs heuristik penulis langsung 44,4%.
4. Tier O dan Tier R (eksploratif).
5. Biaya: jawaban dan token masuk per kondisi × tier.

### Kerangka laporan (English)

1. Introduction and problem.
2. Related work (dicek ke PDF).
3. System:
   - Agent A, B, C, orchestrator, guard v2, edit format.
   - Ini termasuk cerita v1 → audit → v3 secara singkat.
4. Benchmark:
   - Tier S, X150, X400, O, R.
   - Pembekuan + hash.
   - Kebocoran yang dicegah.
5. Experimental design: kondisi K0–K4, metrik benar, statistik, aturan pra-registrasi.
6. Results:
   - RQ1–RQ4.
   - Uji ketahanan hakim.
7. Threats to validity / limitations (FACTS §9).
8. Plan for semester 2.
9. Appendix: perintah reproduksi, commit beku, daftar berkas.

### Slide

Dibangun dari `Documentation/Presentasi-Poin.md`, diperbarui dengan hasil F6, dalam English. Bentuk akhir (deck) diputuskan saat dibuat.

## F7b: demo FPGA (semester 2)

**Keputusan user:** demo di FPGA, kode rusak (sebelum VeriFix) vs kode benar (sesudah VeriFix), dengan contoh rem darurat. Model papan **belum diketahui** (milik dosen).

### Pisahkan dari benchmark

- Desain demo ada di folder tersendiri `demo/brake/`, terpisah dari `data/` dan semua manifest F6. Desain ini **tidak** dihitung sebagai angka eksperimen.
- Bug demo ditanam sendiri, jadi demo **bukan bukti tambahan** untuk riset. Ini disebut saat demo.
- Rem mobil asli biasanya bukan FPGA. Disebut sebagai contoh sederhana.

### Urutan

1. **Desain benar** `brake_ref.sv`: masukan jarak + kecepatan (sakelar), keluaran rem/peringatan (LED/7-segmen). Ditambah spec bahasa alami dan testbench, **ditulis sebelum bug dipilih**.
2. **Bug satu baris** dipilih dan di-commit sebelum VeriFix dijalankan. Contoh: perbandingan terbalik, sehingga rem tidak menyala saat terlalu dekat.
3. **VeriFix dijalankan** dengan kondisi K3 (Agent A + tangga), model sama dengan F6, lewat DGX. Semua masukan dan keluaran disimpan. Hasilnya dilaporkan apa adanya, termasuk kalau VeriFix gagal.
4. **Simulasi** sebelum/sesudah (Icarus) + hakim akhir.
5. **Sintesis generik** dengan Yosys (`synth`) untuk memastikan desain bisa disintesis. Ini tidak bergantung papan.
6. **Setelah model papan diketahui:** pembungkus top-level (sakelar/LED/clock papan), file constraint, dan bitstream (Vivado/Quartus/nextpnr sesuai papan). Uji di papan.
7. **Demo real-time:** dua bitstream (rusak dan hasil VeriFix), atau satu sakelar pemilih. Plus cadangan rekaman video kalau papan bermasalah.

### Yang harus user cek

- Model papan FPGA dosen dan cara meminjamnya.
- Toolchain yang dibutuhkan papan itu (Vivado/Quartus bisa berat untuk laptop thin-and-light).
