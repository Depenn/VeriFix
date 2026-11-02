# Kerangka Presentasi Progress VeriFix (±10 slide)

Angka diambil dari `VERIFIX-FACTS.md` (2 Nov 2026). Tiap slide berisi
**judul**, **isi slide** (singkat, untuk ditaruh di slide), dan **yang
diucapkan** (catatan pembicara).

---

### 1. Judul
- VeriFix: Perbaikan Bug Verilog Otomatis dengan Pipeline Tiga Agen
- Nama tim, dosen pembimbing, tanggal

### 2. Masalah
- **Slide:** LLM bisa menulis Verilog, tapi lemah saat memperbaiki kode yang sudah ada
- **Ucapkan:** Debugging hardware itu mahal. Kalau AI disuruh memperbaiki, ia
  sering mengubah terlalu banyak atau menghasilkan kode yang terlihat benar
  tapi salah fungsi. Sistem terbaik di benchmark HDL-FixBench pun hanya
  berhasil 40,3%.

### 3. Ide utama
- **Slide:** Cari dulu → perbaiki sedikit → buktikan dengan simulasi
- **Ucapkan:** Dari paper HDL-FixBench, perbaikan yang berhasil biasanya kecil
  dan terarah. Jadi AI tidak kami beri seluruh file. Kami tunjukkan dulu baris
  yang dicurigai.

### 4. Arsitektur
- **Slide:** diagram A → B → C + loop + rollback (salin dari FACTS §4)
- **Ucapkan:** A tanpa AI (aturan), B pakai AI dan dijaga line guard, C pakai
  simulator Icarus. Loop maksimal 5 kali. Kalau hasilnya memburuk, rollback.

### 5. Contoh nyata: gerbang XNOR (Prob012)
- **Slide:** 4 kotak: kode benar → kode rusak (`~(~(a^b))`) → A tunjuk baris 8 → B perbaiki → C PASS
- **Ucapkan:** Awalnya 219 dari 219 sampel salah. Setelah satu putaran, 0
  mismatch. *(Kalau memungkinkan, demo live: perintahnya ada di FACTS §4.)*

### 6. Dataset
- **Slide:** VerilogEval v2, 156 soal; 12 operator mutasi; hanya bug yang terbukti gagal testbench yang disimpan
- **Ucapkan:** Bug disuntik ke jawaban benar, jadi kunci jawabannya ada.
  Hasilnya 737 pasangan dari 156 soal.

### 7. Anti-curang
- **Slide:** Hash SHA-256 untuk 156 testbench; line guard; AI tidak pernah menulis file
- **Ucapkan:** Tanpa ini, cara termudah bagi AI untuk "lolos" adalah mengubah
  testbench-nya. Ini sudah diuji dengan tes tamper.

### 8. Hasil sejauh ini
- **Slide:**
  - Agent A: Top-1 61,5% · Top-3 82,9% · MRR 0,737 (N=737)
  - Pipeline: 3/3 PASS (uji awal)
  - 24/24 unit test lulus
- **Ucapkan:** Akurasi Agent A ini *in-distribution*, karena aturannya dirancang
  dengan mengetahui jenis bug yang kami suntikkan. 3/3 masih sampel kecil.
  Angka resmi datang dari eksperimen berikutnya.

### 9. Keterbatasan & perbaikan yang sedang dikerjakan
- **Slide:** bug sintetis · modul kecil · model gratis tidak deterministik · spesifikasi untuk AI sedang diperbaiki
- **Ucapkan:** Kami menemukan bahwa spesifikasi yang dikirim ke AI masih memuat
  petunjuk jenis bug. Ini sedang diperbaiki sebelum eksperimen resmi, supaya
  hasilnya adil.

### 10. Rencana ke depan
- **Slide:** timeline fase 7–11 (dari FACTS §7)
- **Ucapkan:** Pertanyaan riset utamanya: *apakah lokalisasi (Agent A) membuat
  AI lebih sering berhasil?* Jawabannya dari eksperimen 40 pasangan dengan vs
  tanpa Agent A.
