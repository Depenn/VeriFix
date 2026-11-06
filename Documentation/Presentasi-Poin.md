# Kerangka Presentasi Progress VeriFix (±14 slide)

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

### 8. Audit validitas: kenapa kami mengaudit pipeline sendiri
- **Slide:** Sebelum eksperimen resmi, kami cek 3 syarat:
  (1) AI tidak tahu jawabannya · (2) Agent A diuji pada data baru · (3) hakim menilai dengan benar
  → **ketiganya ternyata bermasalah, dan ketiganya sudah diperbaiki**
- **Ucapkan:** Klaim riset kami cuma sah kalau tiga syarat ini terpenuhi. Kami lebih
  memilih menemukan masalahnya sendiri sekarang daripada ditemukan saat sidang.

### 9. Temuan #1: spesifikasi membocorkan jenis bug
- **Slide:** sebelum/sesudah. `"kondisi if dibalik"` → `"The module should implement an XNOR gate."`
  · hasil eksperimen terkontrol (10 pasangan): bocor 10/10 vs asli 10/10 PASS (tidak ada efek pada sampel ini, tapi wajib diperbaiki demi validitas)
- **Ucapkan:** AI dulu diberi deskripsi bug dari mesin suntik. Sekarang AI diberi
  spesifikasi asli soal, dan 741 test otomatis menjaga supaya bocoran ini tidak
  kembali.

### 10. Temuan #2: Agent A diuji pada data yang dipakai menyusunnya
- **Slide:** tabel 4 baris (dev / **heldout** / tanpa aturan khusus / tebak acak)
  - Agent A heldout: **Top-1 48,9% · Top-3 71,7% · MRR 0,620** (272 pasangan)
  - Tebak acak: 5,8% · 16,6%
  - Tanpa aturan khusus-operator: 9,6% · 29,8%
- **Ucapkan:** Angka lama 68,8% turun jadi 48,9% di soal yang belum pernah dilihat.
  Itu angka jujurnya, dan masih 8× lebih baik dari menebak. Tapi kalau aturan
  khusus-bug dimatikan, hasilnya hampir sama dengan acak. Jadi Agent A itu detektor
  pola bug yang sudah dikenal.

### 11. Temuan #3: hakim (Agent C) bisa memberi PASS palsu
- **Slide:** potongan log Prob058 (output 1 salah 219×, output 2–3 "no mismatches")
  · dampak: aturan lama memberi PASS palsu pada **221 dari 737 kode rusak (30%)**, di 47 soal multi-output; aturan baru: **0**
- **Ucapkan:** Agent C dulu menganggap lolos kalau ada tulisan "no mismatches" di
  log, padahal itu hanya untuk satu output. Sekarang PASS hanya kalau total
  mismatch = 0. Kami menemukannya justru saat menguji perbaikan #1.

### 12. Hasil setelah perbaikan
- **Slide:**
  - Agent A (heldout): Top-1 48,9% · Top-3 71,7%
  - GATE 2: **lulus**. Pipeline jalan sendiri di 30 pasangan, 29/30 PASS (split dev, optimistis)
  - Test otomatis: 24 → **844** lulus
- **Ucapkan:** GATE 2 membuktikan sistemnya jalan sendiri dan hasilnya bisa diulang.
  Angka 29/30 bukan akurasi, karena soalnya dipakai saat menyusun Agent A. Angka resmi
  dari eksperimen fase 8–9 pada soal heldout.

### 13. Keterbatasan
- **Slide:** bug sintetis (12 jenis) · modul kecil · Agent A belum diuji pada jenis bug baru · model gratis tidak deterministik
- **Ucapkan:** Kami jujur soal batasnya. Agent A sudah diuji pada soal baru, tapi
  jenis bug-nya masih sama.

### 14. Rencana ke depan
- **Slide:** timeline fase 7–11 (dari FACTS §7)
- **Ucapkan:** Pertanyaan riset utamanya: *apakah lokalisasi (Agent A) membuat
  AI lebih sering berhasil?* Jawabannya dari eksperimen 40 pasangan dengan vs
  tanpa Agent A.
