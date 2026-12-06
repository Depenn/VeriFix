> **USANG (label 27 Nov 2026).** Sebagian besar jawaban masih era v1 (angka 2 Nov): model `big-pickle` (v3: `qwen3.8` lewat `http`), GATE 2 29/30 tanpa catatan bocoran (FACTS §6d), "target 30–50%" dan fase 8–9 (diganti F6), line guard v1 (v3: blok EDIT maks 5 baris). Cocokkan setiap jawaban dengan `VERIFIX-FACTS.md` sebelum dipakai. Dibangun ulang di F7a dari FACTS dan `Documentation/F7/Report-Semester1-draft.md`.

# Bank Tanya-Jawab VeriFix (persiapan bimbingan/sidang)

Semua angka diambil dari `VERIFIX-FACTS.md` (verifikasi 2 Nov 2026).
Cara pakai: baca pertanyaannya, jawab dulu **pakai kata-kata sendiri**, baru
cocokkan dengan jawaban di sini. Jawaban di sini adalah poin inti, bukan
naskah hafalan.

---

## A. Gambaran besar

**1. VeriFix itu apa?**
Program yang memperbaiki kode Verilog yang salah secara otomatis. Agent A
menunjuk baris yang dicurigai, Agent B (AI) memperbaiki baris itu saja,
lalu Agent C menjalankan simulasi untuk membuktikan perbaikannya benar.
Kalau belum benar, B dan C diulang, maksimal 5 kali.

**2. Masalah apa yang diselesaikan?**
Debugging hardware memakan sebagian besar waktu desain chip. LLM bagus
untuk *menulis* Verilog baru, tapi sering merusak kode kalau disuruh
*memperbaiki*: patch-nya kebesaran atau kelihatan benar tapi salah fungsi.

**3. Apa bedanya dengan langsung tanya ChatGPT "tolong perbaiki kode ini"?**
Ada tiga hal. (a) AI hanya boleh mengubah baris yang ditunjuk Agent A, jadi
patch-nya kecil. (b) Hasilnya dibuktikan oleh simulator, bukan dipercaya
begitu saja. (c) Kalau gagal, AI diberi feedback dari simulator lalu
mencoba lagi, dan kalau hasilnya memburuk, sistem rollback ke versi terbaik.

**4. Kenapa harus 3 agent? Kenapa tidak satu AI saja?**
Tiap agent punya tugas yang bisa diukur sendiri-sendiri. Agent A diukur
lewat akurasi lokalisasi, Agent B lewat tingkat perbaikan, Agent C bersifat
deterministik. Dengan begitu kita tahu bagian mana yang lemah. Ini juga
didukung paper ARSP: 142 dari 145 bug (97,9%) berada di dalam satu fragmen
semantik (median 34 baris), jadi perbaikan yang terarah masuk akal.

## B. Data & eksperimen

**5. Datanya dari mana?**
Dari VerilogEval v2, 156 soal. Tiap soal punya spesifikasi, jawaban benar,
dan testbench yang memeriksa dirinya sendiri. Kami **menyuntikkan bug**
secara otomatis ke jawaban yang benar, jadi kami tahu persis baris mana
yang rusak (kunci jawaban).

**6. Kenapa bug-nya dibuat sendiri, bukan bug asli?**
Supaya ada kunci jawaban dan jumlah datanya banyak. Bug asli dengan kunci
jawaban sangat langka. CirFix (ASPLOS 2022) hanya punya 32 skenario, dan 16
di antaranya kami pakai sebagai Tier R (satu modul, bisa dijalankan Icarus).
Bug sintetis tetap keterbatasan yang kami akui.

**7. Bagaimana memastikan bug suntikan itu benar-benar bug?**
Mutan hanya disimpan kalau bisa dikompilasi **dan** testbench-nya gagal
(mismatch > 0). Mutan yang tetap lolos testbench dibuang (118 dibuang di
build 7 Okt).

**8. Berapa banyak pasangan bug?**
737 pasangan dari 156 soal (semua soal VerilogEval tercakup).

**9. Contoh jenis bug-nya?**
`logic_invert` (menambah `~`), `if_negate` (membalik kondisi if),
`case_value` (mengubah label case), `cmp_flip` (`<` jadi `>`), `op_swap`
(`&` jadi `|`), `posedge_to_negedge`, dll. Totalnya 12 operator.

**10. Eksperimen utamanya apa?**
Membandingkan pipeline **dengan** Agent A vs **tanpa** Agent A (AI
diberi seluruh file), masing-masing pada 40 pasangan. Kalau "dengan A"
lebih sering berhasil, ide "cari dulu, baru perbaiki" terbukti.

## C. Angka

**11. Seberapa akurat Agent A?**
Angka resmi diukur pada **272 pasangan yang tidak pernah dilihat** saat aturandisusun (Prob128–156): Top-1 48,9%, Top-3 71,7%, MRR 0,620. Artinya, di sekitar
7 dari 10 kasus baris bug ada di 3 tebakan teratas. Tebak acak cuma 5,8% / 16,6%.

**12. Apa itu MRR?**
Rata-rata dari 1/peringkat. Kalau jawaban benar ada di peringkat 1, skornya
1. Peringkat 2 dapat 0,5, peringkat 4 dapat 0,25. Makin dekat ke 1 makin
bagus.

**13. Bagaimana kalian tahu angka Agent A tidak terlalu bagus untuk jadi kenyataan?** *(pertanyaan jebakan, siapkan baik-baik)*
Kami sempat curiga juga, dan ternyata benar. Aturan Agent A disetel dengan
melihat soal Prob001–127, lalu diuji di soal yang sama (Top-1 68,8%). Setelah
kami pisahkan, di soal yang belum pernah dilihat Top-1-nya turun ke 48,9%.
Angka inilah yang kami laporkan. Aturannya juga sudah kami bekukan.
Kami juga mengukur: kalau aturan yang dibuat khusus untuk tiap jenis bug
dimatikan, Top-1 tinggal 9,6%, hampir sama dengan tebak acak (5,8%). Jadi
Agent A adalah **detektor pola bug yang sudah dikenal**. Untuk jenis bug baru,
akurasinya kemungkinan jauh lebih rendah. Titik lemahnya `cmp_flip` dan
`op_swap` (0% Top-1 di data heldout).

**14. Berapa tingkat keberhasilan perbaikannya?**
GATE 2 (30 pasangan): 29/30 PASS. Tapi sampelnya dari soal yang dipakai menyusun
aturan Agent A, sehingga angka itu optimistis dan bukan akurasi resmi. GATE 2 hanya
membuktikan pipeline bisa jalan sendiri dan hasilnya bisa diulang. Angka resmi datang
dari eksperimen fase 8–9 pada soal heldout. Target realistis 30–50%.

**15. Kenapa targetnya cuma 30–50%?**
Target itu dari rencana v1 dan dibandingkan dengan paper "HDL-FixBench" yang
ternyata tidak bisa ditemukan, jadi tidak kami pakai lagi. Hasil v3 (F6,
heldout) dilaporkan apa adanya per tier: % benar K3 90,0 (S), 75,0 (X150),
70,0 (X400). Pembanding terverifikasi: CirFix 16/32 benar pada bug buatan ahli.

## D. Desain & anti-curang

**15b. Bagaimana kalian yakin hakimnya (Agent C) sendiri benar?**
Kami mengauditnya. Kami menyimulasikan semua 737 kode yang pasti rusak, dan
seharusnya tidak ada satu pun yang lolos. Ternyata Agent C versi lama
meloloskan 221 di antaranya (30%), karena salah membaca log di modul
multi-output. Sekarang PASS hanya kalau total mismatch = 0, hasilnya 0 dari
737, dan ada test otomatis yang menjaganya.

**15c. Apakah bocoran spesifikasi membuat hasil kalian sebelumnya tidak sah?**
Kami ukur. Pada 10 pasangan yang sama, spesifikasi bocor dan asli
sama-sama 10/10 PASS, jadi hasil kami tidak bergantung pada bocoran itu.
Tetap kami perbaiki, karena eksperimen yang sah tidak boleh memberi AI kunci
jawaban.

**16. Bagaimana kalau AI curang, misalnya mengubah testbench?**
Semua 156 testbench diberi hash SHA-256 sebelum dan sesudah pipeline. Kalau
ada yang berubah, hasilnya `TAMPERED` dan ditolak. AI juga tidak pernah
menulis file sendiri. Pipeline yang menulis kandidat, dan AI dijalankan di
folder terpisah di luar repo.

**17. Bagaimana kalau AI mengubah baris lain?**
Line guard membandingkan kode lama dan baru (diff). Jawaban ditolak kalau
mengubah baris di luar daftar curiga (toleransi ±1 baris), menyisipkan atau
menghapus baris, menambah statement, atau menambah lebih dari 3 token di satu baris.
Aturan terakhir ditambahkan karena di GATE 2 AI menyisipkan `1'b1 ? ... :` sehingga
baris bug jadi kode mati: simulator lulus, tapi bug-nya tidak diperbaiki.

**18. Apa itu rollback, dan kenapa perlu?**
Setiap kandidat diberi skor (PASS < mismatch sedikit < mismatch banyak <
gagal compile). Kalau percobaan baru lebih buruk dari yang terbaik
sebelumnya, kita kembali ke yang terbaik. Ide ini diambil dari paper MEIC.

**19. Kenapa Agent A tidak pakai AI?**
Supaya gratis, cepat (ratusan kasus dalam hitungan detik), deterministik, dan
hasilnya bisa dijelaskan ("baris 8 karena aturan X").

## E. Teknologi & keputusan scope

**20. Model AI apa yang dipakai?**
`opencode/big-pickle`, gratis, dipanggil lewat `opencode run`. Endpoint
HTTP-nya menolak panggilan dari luar OpenCode, jadi kami pakai CLI.

**21. Kenapa tidak fine-tune model sendiri (LoRA) seperti di proposal awal?**
Waktunya 11 minggu, sedangkan fine-tuning butuh 1–2 bulan dan GPU. Selain
itu, paper HWFixBench menemukan model Verilog hasil fine-tune kadang malah
lebih buruk dari base model-nya. Jadi kami fokus pada arsitektur dan
lokalisasi.

**22. Kenapa Icarus, bukan Verilator?**
Icarus sudah terpasang, cukup untuk modul kecil, dan testbench VerilogEval
bisa jalan di Icarus setelah 2 penyesuaian (flag `-g2012` dan memindahkan
blok `$dumpvars`).

**23. Apa kontribusi kalian dibanding paper yang sudah ada?**
(a) Pipeline 3 agent yang ringan, jalan di laptop dengan model gratis.
(b) Dataset 737 pasangan bug yang tervalidasi simulasi dari VerilogEval.
(c) Eksperimen pembanding yang mengukur seberapa besar lokalisasi membantu
perbaikan.
(d) Mekanisme anti-curang yang sederhana tapi terbukti (tes tamper).

## F. Keterbatasan & ke depan

**24. Apa kelemahan terbesar proyek ini?**
Bug-nya sintetis dan modulnya kecil. Agent A diukur in-distribution.
Model gratis via CLI tidak deterministik. Feedback dari Agent C juga
masih minim.

**25. Apa langkah berikutnya?**
GATE 2 sudah lulus (6 Nov). Berikutnya eksperimen dengan vs tanpa Agent A pada
soal heldout, lalu penulisan laporan.

**26. Kalau ada waktu lebih, apa yang akan ditambah?**
Uji Agent A pada bug yang tidak dibuat oleh mesin suntik. Perkaya feedback
Agent C, misalnya nilai sinyal di titik mismatch pertama. Bandingkan beberapa
model gratis.

---

## G. Ringkasan semua hasil v3 (ditambah 3 Des 2026, berlaku untuk v3)

Angka disalin dari `VERIFIX-FACTS.md` §5/§7 dan `Documentation/F7/tables/` (per 27 Nov). Kalau beda, FACTS yang benar.

**Legenda kondisi** (model, format EDIT, anggaran 5 jawaban sama; yang beda hanya info lokasi):

| Kode | Nama | Yang diterima Agent B / wilayah yang boleh diedit |
|---|---|---|
| K0 | regen | Spec saja, tanpa kode rusak; tulis ulang dari nol (cek "hafalan"). Hanya Tier S |
| K1 | tanpa lokasi | Seluruh modul + log; boleh edit di mana saja (garis dasar) |
| K3 | Agent A v3 + tangga | Fragmen hasil Agent A v3, melebar tiap jawaban gagal: fragmen #1, #1, top-3, kerucut, seluruh modul |
| K4 | orakel | Fragmen yang pasti memuat bug (kunci jawaban); batas atas manfaat lokalisasi |

**Legenda tier:**

| Tier | Isi | Panjang (baris mentah) |
|---|---|---|
| S | Pasangan VerilogEval asli, 12 operator mutasi lama | median 38 |
| X150 / X400 | Bug Tier S ditanam di modul rakitan (logika benar dari soal lain) | median 171 / 443 |
| OS / OX400 | 6 operator mutasi baru (dibuat setelah Agent A beku), di S dan X400 | S / ±400 |
| R | 16 bug buatan manusia dari CirFix | pendek |

**Metrik:** *lolos* = PASS testbench umpan balik. *benar* = lolos + stimulus acak baru (seed 7001–7003) PASS + Yosys bukan BEDA. Dev = data penyetelan (bukan akurasi); heldout = angka resmi.

| Fase | Split | Tier | N | Metrik | K0 | K1 | K3 | K4 | Catatan |
|---|---|---|---|---|---|---|---|---|---|
| F1 | dev | S | 20 | lolos | 16 | 20 | – | 20 | K0 setelah bug loop diperbaiki |
| F1 | dev | X400 | 20 | lolos | – | 17 | – | 20 | Gerbang H: selisih 15 poin = ambang → lanjut |
| F1 perluasan | dev | X400 | 47 | lolos | – | 41 | – | 46 | p = 0,125 |
| F3 uji K3 | dev | X400 | 47 | lolos | – | 41 | 45 | 46 | K3 45/45 juga benar |
| F4 tangga | dev | X400_tune, Top-1 meleset | 20 | benar | – | 12 | 15 (K3v2: 13) | – | K3v2 kalah 0:2 → v1 dipakai |
| F4 tangga | dev | X400_tune, Top-1 kena | 20 | benar | – | 15 | 17 (K3v2: 17) | – | |
| **F6 Inti** | heldout | S | 40 | benar | 25 (62,5%) | 36 (90,0%) | 36 (90,0%) | 39 (97,5%) | |
| **F6 Inti** | heldout | X150 | 40 | benar | – | 28 (70,0%) | 30 (75,0%) | 36 (90,0%) | K4 vs K1 p = 0,0215 |
| **F6 Inti** | heldout | X400 | 40 | benar | – | 27 (67,5%) | 28 (70,0%) | 32 (80,0%) | |
| F6 Tier O | heldout | OS | 30 | benar | – | 20 | 19 | – | eksploratif |
| F6 Tier O | heldout | OX400 | 30 | benar | – | 12 | 13 | – | eksploratif |
| F6 Tier R | – | R | 16 | benar | – | 8 | 8 | – | eksploratif, pasangan identik |

Kesimpulan F6: K3 vs K1 tidak terdeteksi beda (semua p ≥ 0,6). K4 > K1 di ketiga tier (3:0, 9:1, 7:2), signifikan
hanya X150 dan tidak lolos Bonferroni. Uji ketahanan hakim (Yosys tanpa batas waktu) dilaporkan terpisah, angka di atas tidak berubah.
