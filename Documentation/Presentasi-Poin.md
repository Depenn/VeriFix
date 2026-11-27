> **USANG (label 27 Nov 2026).** Kerangka ini berhenti di F0–F3 (26 Nov). Hasil F4–F6, status fase, dan timeline (dua semester, bukan ±20 Des) sudah berubah, dan kalimat "semua angka v3 adalah dev" tidak berlaku lagi sejak F6 (heldout). Tetap jadi bahan slide F7a (`Documentation/F7/Rencana.md`), diperbarui dari `VERIFIX-FACTS.md` §5/§7 dan `Documentation/F7/Report-Semester1-draft.md`.

# Kerangka Presentasi Progress VeriFix (±18 slide)

Angka diambil dari `VERIFIX-FACTS.md` (diperbarui 26 Nov 2026). Tiap slide berisi
**judul**, **isi slide** (singkat, untuk ditaruh di slide), dan **yang
diucapkan** (catatan pembicara).

Alur cerita:
1. Masalah dan ide.
2. Versi pertama (v1) dan audit yang menemukan masalahnya sendiri.
3. Kenapa kami pindah ke rencana v3.
4. Hasil v3 sejauh ini (F0–F3).
5. Keterbatasan dan rencana.

Semua angka v3 adalah **dev (eksploratif)**, kecuali heldout Agent A v3. Ucapkan ini
setiap kali angka muncul.

---

## Bagian 1: Masalah dan ide

### 1. Judul
- VeriFix: Perbaikan Bug Verilog Otomatis dengan Pipeline Tiga Agen
- Nama tim, dosen pembimbing, tanggal

### 2. Masalah
- **Slide:** LLM bisa menulis Verilog, tapi lemah saat memperbaiki kode yang sudah ada
- **Ucapkan:**
  - Debugging hardware itu mahal.
  - Kalau AI disuruh memperbaiki, ia sering mengubah terlalu banyak, atau menghasilkan kode yang terlihat benar tapi fungsinya salah.
  - CirFix (ASPLOS 2022), sistem perbaikan otomatis untuk Verilog, hanya memperbaiki dengan benar 16 dari 32 bug yang ditanam tiga ahli hardware.

### 3. Ide utama
- **Slide:** Cari dulu → perbaiki sedikit → buktikan
  - Agent A **mencari** lokasi bug.
  - Agent B (AI) **memperbaiki** dengan edit kecil.
  - Agent C **memeriksa** dengan simulator.
- **Ucapkan:**
  - Perbaikan yang berhasil biasanya kecil dan terarah.
  - Jadi AI tidak disuruh menulis ulang. AI hanya boleh mengubah beberapa baris, dan hasilnya selalu dibuktikan dengan simulasi.

### 4. Dataset
- **Slide:**
  - VerilogEval v2: 156 soal.
  - Bug disuntik otomatis dengan 12 operator mutasi.
  - **737 pasangan bug**; hanya bug yang terbukti gagal testbench yang disimpan.
- **Ucapkan:**
  - Bug disuntik ke jawaban yang benar, jadi kunci jawabannya ada. Kami tahu persis baris mana yang rusak.
  - Contoh: `assign out = ~(a^b);` (XNOR) dirusak menjadi `~(~(a^b))`, yang hasilnya XOR. Testbench gagal 219 dari 219 sampel.

---

## Bagian 2: Versi pertama dan audit

### 5. Audit validitas: kenapa kami mengaudit pipeline sendiri
- **Slide:** Sebelum eksperimen resmi, kami cek 3 syarat:
  1. AI tidak tahu jawabannya.
  2. Agent A diuji pada data baru.
  3. Hakim menilai dengan benar.

  → **ketiganya ternyata bermasalah, dan ketiganya sudah diperbaiki**
- **Ucapkan:**
  - Klaim riset kami cuma sah kalau tiga syarat ini terpenuhi.
  - Kami lebih memilih menemukan masalahnya sendiri sekarang daripada ditemukan saat sidang.

### 6. Tiga temuan audit (2 Nov)
- **Slide:** tabel 3 baris

| Masalah | Dampak | Perbaikan |
|---|---|---|
| Spesifikasi untuk AI berisi deskripsi bug ("kondisi if dibalik") | AI diberi kunci jawaban | Spec asli soal, dijaga 741 test otomatis |
| Agent A dinilai pada soal yang dipakai menyusunnya | Top-1 68,8% terlalu optimistis | Heldout: **48,9%** (acak 5,8%) |
| Agent C memberi PASS kalau ada "no mismatches" untuk *satu* output | PASS palsu di **221 dari 737** kode rusak (30%) | PASS hanya kalau total mismatch = 0 → **0** |

- **Ucapkan:**
  - Ketiganya akan membuat hasil kami terlihat lebih bagus dari kenyataan.
  - Temuan ketiga justru kami temukan saat menguji perbaikan pertama.

### 7. Temuan audit #4 (6 Nov): AI bisa membaca kunci jawaban
- **Slide:**
  - Jalur model gratis lewat CLI ternyata memberi AI akses tool (baca file).
  - Di log terlihat AI membuka `*_ref.sv` (jawaban benar), termasuk soal heldout.
  - → eksperimen fase 8 **dihentikan**, dan hasilnya tidak dipakai.
- **Ucapkan:**
  - Ini alasan terbesar kami pindah jalur.
  - Sekarang model hanya dipanggil lewat HTTP: AI hanya menerima teks prompt dan tidak bisa membuka file apa pun.
  - Sistem menolak menyimpan hasil resmi kalau jalurnya bukan HTTP.

---

## Bagian 3: Pindah ke rencana v3

### 8. Kenapa rencana diubah (25 Nov)
- **Slide:** sebelum vs sesudah

| | v1 | **v3** |
|---|---|---|
| Pertanyaan | "Apakah Agent A membantu?" di modul 20–30 baris | "**Pada panjang modul berapa** lokalisasi mulai menentukan, dan seberapa besar?" |
| Model | Model gratis lewat CLI (tidak deterministik, bisa baca file) | **qwen3.8 (27B) di DGX Spark kampus**, lewat HTTP, seed 42, temperatur 0 |
| Agent A | Aturan regex | **Berbasis bukti simulasi** (regex tetap jadi pembanding) |
| Hakim | Testbench saja | Testbench + **stimulus baru + ekuivalensi formal (Yosys)** |
| Modul uji | ±20–30 baris | Tier S (asli) + **Tier X400 (±400 baris)** |

- **Ucapkan:**
  - Di modul 20 baris, AI sudah hampir selalu berhasil tanpa bantuan. Jadi pertanyaan "apakah Agent A membantu" tidak bisa dijawab di sana.
  - Lokalisasi baru berarti kalau modulnya panjang. Karena itu kami membangun modul 400 baris.

### 9. Empat kondisi yang dibandingkan
- **Slide:**
  - **K0:** tulis ulang dari spesifikasi (tanpa melihat kode rusak).
  - **K1:** perbaiki tanpa info lokasi.
  - **K3:** lokasi dari Agent A v3.
  - **K4:** lokasi sempurna (orakel, batas atas).
- **Ucapkan:**
  - K4 adalah batas atas, yaitu kalau lokalisasinya sempurna.
  - Selisih K1 → K4 adalah ruang yang bisa direbut lokalisasi. Pertanyaannya: berapa bagian yang direbut Agent A (K3)?

### 10. Tier X400: modul 400 baris dari soal asli
- **Slide:**
  - Beberapa soal VerilogEval digabung jadi satu modul datar ±400 baris.
  - Nama sinyal netral (`n123`), deklarasi dikumpulkan di atas, statement dicampur, dan output satu bagian dirangkai ke bagian lain.
  - Setiap modul lolos 4 pemeriksaan otomatis (47/48 lolos).
  - Testbench pembanding: modul rusak vs modul benar, dengan stimulus acak.
- **Ucapkan:**
  - Supaya AI tidak bisa menebak soal asalnya dari nama sinyal, dan bug-nya harus dicari di antara ±400 baris.

### 11. Cara AI mengedit dan cara kami menilai
- **Slide:**
  - AI menjawab dengan blok `EDIT a-b / OLD / NEW / END`. Teks OLD harus persis sama dengan kode asli.
  - Maks 5 baris berubah, dan hanya di baris yang diizinkan.
  - Anggaran 5 jawaban; kalau hasilnya memburuk, rollback.
  - **"Benar"** = lolos testbench + lolos stimulus baru (seed lain) + tidak terbukti beda oleh Yosys.
- **Ucapkan:**
  - "Lolos testbench" belum tentu benar. Karena itu ada hakim akhir yang terpisah dan tidak pernah dilihat AI.
  - Hakim akhir ini sudah diuji: referensi vs referensi tidak pernah dinilai BEDA (0 dari 156), sedangkan kode rusak dinilai BEDA di 704 dari 737.

---

## Bagian 4: Hasil v3 (F1–F3)

### 12. F1: apakah lokasi berpengaruh? (dev, 47 pasangan X400)
- **Slide:**

| Tier | K0 tulis ulang | K1 tanpa lokasi | K4 lokasi sempurna |
|---|---|---|---|
| S (20 soal asli) | 16/20 | 20/20 | 20/20 |
| X400 (47) | – | **41/47** | **46/47** |

  PASS di jawaban pertama X400: K4 45 vs K1 38
- **Ucapkan:**
  - Di modul pendek, lokasi tidak berpengaruh: tanpa lokasi pun 20/20.
  - Di 400 baris mulai terlihat selisih 10,6 poin. Tapi ini hanya 6 vs 1 pasangan berbeda (p = 0,125), jadi baru arah, belum bukti.
  - Semua yang lolos juga dinilai benar oleh hakim akhir. Tidak ada lolos-palsu yang terdeteksi.

### 13. F3: Agent A v3, lokalisasi berbasis bukti
- **Slide:**
  - Cara kerja: dari output yang gagal di log simulasi → telusuri mundur siapa yang menggerakkan output itu (kerucut) → beri skor setiap potongan kode (Ochiai + jarak).
  - Masukan **hanya kode + log simulasi**, tanpa kunci jawaban.
  - Disetel di data dev, **dibekukan (commit `50072b9`) sebelum melihat heldout**.
- **Ucapkan:**
  - Ini meniru cara engineer men-debug: mulai dari sinyal yang salah, lalu telusuri mundur.
  - Potongan yang berisi bug selalu ada di kerucut (100% di semua set). Pekerjaannya tinggal mengurutkan.

### 14. F3: hasil heldout Agent A v3 (238 pasangan X400 yang belum pernah dilihat)
- **Slide:** diagram batang Top-1. **Pembanding utama: "penulis langsung output gagal" (44,4%)**, yaitu heuristik sederhana yang langsung menunjuk baris yang menulis output yang salah. Batang acak tetap ada tapi kecil/abu-abu.

| Metode | Top-1 | Top-3 |
|---|---|---|
| Tebak acak | 1,2% | – |
| Agent A v1 (regex) | 29,0% | 48,7% |
| **"Penulis langsung output gagal" (pembanding utama)** | **44,4%** | **54,9%** |
| **Agent A v3** | **58,8%** | **81,0%** |

- **Ucapkan:**
  - Ini angka heldout, jadi angka yang jujur.
  - Klaimnya: **+14,4 poin Top-1 dan +26,1 poin Top-3 di atas heuristik sederhana**, bukan "jauh di atas acak". Acak terlalu mudah dikalahkan; heuristik ini yang harus dikalahkan supaya Agent A layak dipakai.
  - Kontrol negatif: kalau Agent A diberi log dari pasangan lain, hasilnya jatuh ke 1,5% (= acak). Artinya Agent A benar-benar memakai bukti, bukan bocoran struktur.
  - Catatan jujur:
    - Di modul pendek, regex v1 masih menang (71,7% vs 59,3%).
    - v3 lemah untuk bug yang jauh dari output, misalnya `posedge_to_negedge` (18%).

### 15. Uji K3: Agent A v3 di dalam loop perbaikan (dev, 47 X400)
- **Slide:**

| | Lolos | PASS jawaban ke-1 |
|---|---|---|
| K1 tanpa lokasi | 41 | 38 |
| **K3 Agent A v3** | **45** | **39** |
| K4 lokasi sempurna | 46 | 45 |

  Hakim akhir: 45/45 lolos juga lolos stimulus baru; 41/45 sama persis dengan jawaban benar.
- **Ucapkan:**
  - K3 menutup 4 dari 5 pasangan selisih K1 → K4.
  - Tapi di jawaban pertama, K3 hampir sama dengan K1. Lokalisasi membantu di 5 pasangan, tapi menghambat di 4 pasangan, dan keempatnya bug `posedge_to_negedge`. Di sana Agent A salah tunjuk, dan AI terkurung di wilayah yang salah.
  - Tangga eskalasi (wilayah diperlebar bertahap) menyelamatkan semuanya kecuali satu.
  - Temuan menarik: di 2 kasus, AI sebenarnya mencoba mengedit baris bug yang benar, tapi ditolak karena di luar wilayah. Ini sinyal yang akan kami pakai di F4.
  - Aturan uji ini ditulis dan di-commit sebelum run.

---

## Bagian 5: Penutup

### 16. Keterbatasan (jujur)
- **Slide:**
  - Bug sintetis (mutasi 1 token), bukan bug buatan manusia.
  - Modul X400 masih dangkal: biasanya bug langsung menulis output yang gagal.
  - Di modul 400 baris, Yosys tidak sanggup membuktikan setara. "Benar" di sana bertumpu pada stimulus baru.
  - Satu model saja; angka F1/K3 masih dev dengan N kecil.
  - Belum ada penghematan token: prompt K3/K4 masih memuat seluruh modul (±17.600 token).
- **Ucapkan:**
  - Kami tahu batasnya, dan sebagian akan dijawab di F5 (jenis bug baru, Tier O) dan F6.

### 17. Proses kerja yang menjaga kejujuran hasil
- **Slide:**
  - Aturan setiap eksperimen ditulis dan di-commit **sebelum** run.
  - Agent A dibekukan sebelum melihat heldout. Tes otomatis memastikan kodenya tidak berubah.
  - Semua jawaban AI disimpan. Run bisa diputar ulang persis tanpa memanggil AI.
  - Testbench dikunci dengan hash. **1864 test otomatis.**
- **Ucapkan:**
  - Kesalahan kami sendiri juga dicatat. Contoh: bug di loop K0 membuat skornya 12/20. Setelah diperbaiki 16/20, dan kedua angka tetap dilaporkan.

### 18. Rencana ke depan (sampai ±20 Des 2026)
- **Slide:** timeline

| Fase | Isi | Status |
|---|---|---|
| F0–F3 | Persiapan, eksperimen nol, hakim akhir, Agent A v3 | ✅ |
| F4 | Tangga eskalasi Agent B (dari temuan K3) | 🟡 format edit selesai |
| F5 | Bekukan benchmark: Tier O (jenis bug baru), manifest | ⬜ |
| F6 | Eksperimen utama di data heldout | ⬜ |
| F7 | Laporan dan demo | ⬜ |

- **Ucapkan:** Pertanyaan utamanya dijawab di F6, di data heldout:
  - Seberapa besar lokalisasi membantu di modul panjang?
  - Berapa persen "lolos testbench" yang sebenarnya salah?
  - Berapa biayanya per bug?
