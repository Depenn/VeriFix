# F6: Eksperimen utama (hasil)

Dijalankan 26–27 November 2026 sesuai `Rencana.md` (commit `fae2cf2`, ditulis sebelum run pertama).

- Berkas beku tidak berubah: `git diff 2034914` pada daftar beku (FACTS §7 F4) kosong. Sampel dan hash tidak berubah sejak `10ab8c0`.
- Model: `qwen3.8:latest` di DGX lewat tunnel. Digest dicek `run_f1.py::check_digest` di awal setiap batch (batch berhenti kalau beda), dan `run_config.json` di ketiga folder mencatat `aaee06c39dcf2437…`. Setelan: thinking mati, seed 42, temperatur 0, anggaran 5 jawaban, tangga K3 v1.
- **Semua run tuntas, 0 LIMIT:** Inti 400/400, Tier O 120/120, Tier R 32/32.
  - Tunnel sempat putus. Run yang terkena dilanjutkan dengan `--resume`, dan gangguan layanan tidak memakai anggaran (aturan hitung).
- Laporan dibuat oleh `scripts/f6_report.py`. Skrip ini ditulis sesudah rencana dan tidak menambah metrik. Hasilnya ada di `results/v3/f6_{inti,o,r}/f6_report.{md,json}`. Log ada di `results/v3_f6_*_run.log`.
- **"Benar"** = lolos testbench + lolos stimulus baru (seed 7001–7003) + bukan BEDA formal.

## Paket Inti (40 pasangan heldout, 22 soal)

| Tier | Kondisi | Lolos | **Benar** | Benar 95% (Wilson) | Lolos-palsu | PASS jawaban ke-1 | Jawaban total | Token masuk (median) | Detik (median) |
|---|---|---|---|---|---|---|---|---|---|
| S | K0 regen | 25 | **25** | 0,47–0,76 | 0 | 12 | 125 | 2943 | 17,1 |
| S | K1 tanpa lokasi | 37 | **36** | 0,77–0,96 | 1 | 36 | 53 | 1354 | 4,1 |
| S | K3 Agent A + tangga | 37 | **36** | 0,77–0,96 | 1 | 22 | 91 | 1839 | 8,3 |
| S | K4 lokasi orakel | 39 | **39** | 0,87–1,00 | 0 | 35 | 52 | 1360 | 4,0 |
| X150 | K1 | 28 | **28** | 0,55–0,82 | 0 | 24 | 95 | 7376 | 11,4 |
| X150 | K3 | 30 | **30** | 0,60–0,86 | 0 | 20 | 102 | 10548 | 23,4 |
| X150 | K4 | 37 | **36** | 0,77–0,96 | 1 | 35 | 56 | 6735 | 10,6 |
| X400 | K1 | 27 | **27** | 0,52–0,80 | 0 | 23 | 96 | 18574 | 25,4 |
| X400 | K3 | 28 | **28** | 0,55–0,82 | 0 | 21 | 103 | 18844 | 32,8 |
| X400 | K4 | 33 | **32** | 0,65–0,90 | 1 | 32 | 69 | 17714 | 23,6 |

- **Lokalisasi Agent A di run ini:** fragmen peringkat 1 memuat baris bug di jawaban pertama pada **24/40** pasangan, di ketiga tier.
- **Anak tangga tempat K3 lolos:**
  - S: tangga 1 sebanyak 23, tangga 2 sebanyak 4, tangga 3 sebanyak 10.
  - X150: 21 / 6 / 3.
  - X400: 22 / 4 / 2.
  - Tidak ada yang lolos di tangga 4.
- **Menyentuh bug:** semua PASS K1/K3/K4 menyentuh baris bug, kecuali satu (S K1: 36 dari 37). Untuk K0 kolom ini tidak bermakna, karena modul ditulis ulang dan tidak ada edit per baris.

### Perbandingan utama (metrik benar, McNemar eksak, bootstrap klaster per soal 10.000×, seed 6000)

| Tier | Uji | Benar | Selisih | Selang 95% | Hanya kiri : hanya kanan | McNemar p |
|---|---|---|---|---|---|---|
| S | K3 vs K1 | 36 vs 36 | 0,0 poin | −9,8 s.d. 10,0 | 2 : 2 | 1,0 |
| X150 | K3 vs K1 | 30 vs 28 | +5,0 poin | −5,0 s.d. 14,6 | 3 : 1 | 0,625 |
| X400 | K3 vs K1 | 28 vs 27 | +2,5 poin | −7,9 s.d. 13,2 | 3 : 2 | 1,0 |
| S | K4 vs K1 | 39 vs 36 | +7,5 poin | 0,0 s.d. 16,3 | 3 : 0 | 0,25 |
| X150 | K4 vs K1 | 36 vs 28 | **+20,0 poin** | **5,0 s.d. 35,9** | 9 : 1 | **0,0215** |
| X400 | K4 vs K1 | 32 vs 27 | +12,5 poin | 2,7 s.d. 23,1 | 7 : 2 | 0,18 |

**Bacaan (sesuai rencana, tanpa koreksi multiple comparison; ada 6 uji utama):**

1. **K3 vs K1: tidak ada bukti bahwa Agent A + tangga membantu.**
   - Selisihnya kecil dan positif di tier panjang (+5 dan +2,5 poin), tapi semua selang memuat 0 dan semua p ≥ 0,6.
   - Dengan N = 40, efek sebesar ini tidak bisa dibedakan dari nol.
   - K3 juga lebih mahal: jawaban lebih banyak dan waktu sekitar 1,3–2× K1.
2. **K4 vs K1: arahnya sama di ketiga tier (hanya-K4 : hanya-K1 = 3:0, 9:1, 7:2), tapi dengan uji rencana (McNemar) hanya X150 yang signifikan.** Selisihnya lebih besar di X150/X400 daripada di S, tapi tidak naik terus (+7,5 → +20 → +12,5).
   - Di X150, +20 poin dengan p = 0,0215, selang klaster di atas 0.
   - Di X400, +12,5 poin; selang bootstrap klaster di atas 0 tapi McNemar p = 0,18. Bootstrap hanya dipakai untuk selang, uji yang direncanakan adalah McNemar.
   - Di S, +7,5 poin karena K1 sudah 90%, jadi ruang naiknya sedikit.
   - Hanya satu dari enam uji utama yang p < 0,05. Dengan 6 uji, satu p ≈ 0,02 harus dibaca hati-hati (Bonferroni 0,05/6 ≈ 0,008 tidak terlewati). Ini dicatat, bukan disembunyikan.
3. **Celah K3 → K4 adalah ruang yang belum diambil lokalisasi.**
   - Eksploratif K3 vs K4: −7,5 / −15 / −10 poin (S / X150 / X400), p 0,25 / 0,07 / 0,22.
   - Agent A menaruh bug di peringkat 1 hanya pada 24/40 pasangan. Kalau lokasi meleset, K3 paling banter setara K1.
   - **Kesimpulan F6 (hati-hati):** ada indikasi bahwa *lokasi yang benar* membantu (K4, arah konsisten, signifikan di satu tier, tidak lolos koreksi), sedangkan *lokalisasi Agent A versi beku* tidak menghasilkan perbaikan yang terdeteksi.

### Eksploratif lain

- **K0 vs K1 (Tier S):** 25 vs 36 benar (−27,5 poin, selang −52,6 s.d. −2,4, 4 : 15, p = 0,019). Menulis ulang seluruh modul jauh lebih buruk daripada edit kecil, bahkan tanpa lokasi.
- **Kurva dilusi (% benar), grafik utama F7:**

| Kondisi | S | X150 | X400 |
|---|---|---|---|
| K0 | 62,5 | — | — |
| K1 | 90,0 | 70,0 | 67,5 |
| K3 | 90,0 | 75,0 | 70,0 |
| K4 | 97,5 | 90,0 | 80,0 |

- Semua kondisi turun saat modul makin panjang. K4 turun paling pelan dari S ke X150. Celah K4 − K1 melebar dari 7,5 poin (S) ke 20 (X150) dan 12,5 (X400).

## Tier O (30 pasangan, 6 operator baru) — eksploratif

| Tier | Kondisi | Lolos | Benar | Benar 95% | Lolos-palsu | PASS ke-1 | K3: top-1 memuat bug |
|---|---|---|---|---|---|---|---|
| OS | K1 | 20 | 20 | 0,49–0,81 | 0 | 16 | |
| OS | K3 | 19 | 19 | 0,46–0,78 | 0 | 5 | 12/30 |
| OX400 | K1 | 12 | 12 | 0,25–0,58 | 0 | 11 | |
| OX400 | K3 | 14 | 13 | 0,27–0,61 | 1 | 8 | 12/30 |

- K3 vs K1: OS 19 vs 20 (2 : 3, p = 1,0), OX400 13 vs 12 (3 : 2, p = 1,0). Tidak ada beda.
- Pada operator yang tidak pernah dipakai untuk menyetel Agent A, top-1 hanya memuat bug di **12/30** (Inti: 24/40). Di OS, K3 jauh lebih jarang lolos di jawaban pertama (5 vs 16). Dugaan, belum diperiksa per kasus: wilayah sempit yang salah menahan model sampai tangga naik.
- Tier O lebih sulit daripada Inti: K1 66,7% → 40,0% dari OS ke OX400, versus 90 → 67,5 di Inti.

## Tier R (16 skenario CirFix) — eksploratif

| Kondisi | Lolos | Benar | Benar 95% | PASS ke-1 | K3: top-1 memuat bug | K3: anak tangga PASS |
|---|---|---|---|---|---|---|
| K1 | 8 | 8 | 0,28–0,72 | 5 | | |
| K3 | 8 | 8 | 0,28–0,72 | 6 | 14/16 | 1: 6, 3: 1, 4: 1 |

- **Pasangan yang benar identik** di kedua kondisi (0 : 0, p = 1,0). Modulnya pendek (16–102 baris), sehingga lokasi tidak menambah apa-apa walaupun Agent A tepat di 14/16. Ini sesuai catatan F5: Tier R menguji jenis bug buatan manusia, bukan panjang.
- 0 lolos-palsu. Hakim akhir tidak menemukan perbaikan palsu pada bug buatan manusia.
- Di tiap kondisi, 1 dari 8 PASS **tidak menyentuh baris bug** tapi tetap dinilai benar, artinya perbaikan setara di tempat lain. Di Inti dan Tier O, PASS yang tidak menyentuh bug hanya ada di S K1 (1) dan OX400 K3 (1), dua sel yang juga punya lolos-palsu.

## Lolos-palsu (lolos testbench, gagal hakim akhir)

Total 5 dari 402 PASS (Inti + O + R): S K1 1, S K3 1, X150 K4 1, X400 K4 1, OX400 K3 1. Rinciannya:

Hakim akhir dijalankan ulang (27 Nov) pada PASS di sel-sel itu. Yang muncul lagi sebagai lolos-palsu:

| Pasangan | Tier / kondisi | Stimulus baru | Formal |
|---|---|---|---|
| `Prob153_gshare__nonblocking_to_blocking__L41` | S K1 | lolos | BEDA |
| `Prob150_review2015_fsmonehot__logic_invert__L22` | X400 K4 | **gagal** | TAK-TAHU |
| `Prob070_ece241_2013_q2__var_swap__L13` | OX400 K3 | lolos | BEDA |

Dua sisanya (S K3, X150 K4) **tidak muncul lagi**: pada penilaian ulang semua PASS di dua sel itu dinilai benar.

> **Koreksi 6 Des:** lolos-palsu X400 K4 di laporan resmi adalah `Prob155_lemmings4__cmp_flip__L55` (dari `only_b` di `f6_report.json`), bukan `Prob150…L22`. Kegagalan stimulus baru `Prob150…L22` pada penilaian ulang 27 Nov juga tidak muncul lagi. Hanya 2 dari 5 lolos-palsu resmi yang bisa direproduksi. Rincian ada di bagian "Hasil uji ketahanan".

### Temuan: hakim akhir tidak sepenuhnya deterministik (batas waktu dinding Yosys)

- `src/final_judge.py` (beku) memberi **TAK-TAHU** kalau Yosys melewati `FORMAL_TIMEOUT = 300` detik **waktu dinding**. Sesuai definisi yang direncanakan, TAK-TAHU dihitung "bukan BEDA", jadi kandidat dinilai benar.
- Kandidat yang butuh sekitar 300 detik bisa berganti putusan antara BEDA dan TAK-TAHU, tergantung beban laptop. Contoh: kandidat K3 `Prob153_gshare__nonblocking_to_blocking__L41` (S) pada penilaian ulang dengan 2 worker berhenti di 327 detik karena batas waktu, lalu dinilai benar. Laporan F6 (4 worker, sambil Tier O/R berjalan) mencatat satu lolos-palsu di S K3, kemungkinan besar kandidat ini. *(Koreksi 6 Des: dugaan ini salah. Lolos-palsu S K3 adalah `Prob135_m2014_q6b__case_value__L16`, yang SETARA terbukti. Lihat "Hasil uji ketahanan".)*
- **Skala masalah** (penilaian ulang S K3 + X150 K4, 74 PASS): S 26 SETARA / 11 TAK-TAHU; X150 3 SETARA / **34 TAK-TAHU**, 21 di antaranya karena batas 300 detik (dihitung ulang dari `formal_detail`, 27 Nov). Di X150, "benar" hampir seluruhnya bertumpu pada stimulus baru (sama dengan catatan FACTS §9 no. 11 untuk X400).
- **Dampak ke angka:** sel yang terkena bisa bergeser ±1 benar. Di dua sel yang dinilai ulang, S K3 36→37 dan X150 K4 36→37. Arah semua perbandingan utama tidak berubah. Angka di atas tetap angka laporan F6 apa adanya. Keputusan penanganannya ada di bagian berikut.


## Keterbatasan yang lahir dari F6

- N = 40 (Inti) cukup untuk efek ±20 poin, tidak untuk ±5 poin. Kesimpulan "K3 tidak membantu" berarti **tidak terdeteksi**, bukan terbukti nol.
- Satu model, satu seed, temperatur 0 (rencana: variasi model tidak diukur).
- Tier S memakai soal heldout yang sama dengan X150/X400 (pasangan berpasangan). Tier ini bukan sampel independen.
- Agent A dibekukan dengan penyetelan di X400 dev, dan Tier O menunjukkan ia kurang general ke operator baru (12/30 top-1).

### Keputusan (user, 27 Nov): laporkan + uji ketahanan

- **Angka resmi F6 tetap angka laporan di atas.** `src/final_judge.py` tidak diubah.
- **Uji ketahanan (belum dijalankan):** semua PASS F6 dinilai ulang dengan formal tanpa batas waktu dinding. Batas langkah `MAX_STEPS = 24` tetap. Penilaian dijalankan di DGX setelah offload siap, dengan skrip terpisah di luar daftar beku.
- Selisih per sel dan per uji utama dilaporkan **terpisah** sebagai analisis ketahanan, tidak menggantikan angka resmi.

## Hasil uji ketahanan (selesai 6 Des 2026)

- **Cara:** `scripts/f6_robust_judge.py` di DGX. Hakim yang sama, batas waktu dinding Yosys dicabut, `MAX_STEPS = 24` tetap. Ada batas memori 16 GB per proses (`ulimit -v`), 3 worker, nice 19. Jalan 27 Nov sampai 6 Des, termasuk dua reboot DGX oleh pihak lain; hasil disimpan di cache per kandidat.
- **Hasil:** `results/v3/f6_{inti,o,r}/judge_robust.json` dan `f6_robust.md`. Tabel English: `Documentation/F7/tables/t9_judge_robustness.md`, dibuat oleh `scripts/f7_tables.py`.
- **Lama:** 118 dari 321 PASS Inti butuh lebih dari 300 detik. Yang terlama 28,5 jam.

### Angka

- Tier O dan Tier R **identik** dengan angka resmi.
- Inti: 7 dari 10 sel identik. Tiga sel naik +1: **S K3 36→37, X150 K4 36→37, X400 K4 32→33**.
- **Tidak ada BEDA baru.** BEDA yang tersisa hanya 2 lolos-palsu yang memang tercatat resmi: `Prob153_gshare__nonblocking_to_blocking__L41` (S K1) dan `Prob070_ece241_2013_q2__var_swap__L13` (OX400 K3).
- **Rincian TAK-TAHU Inti** (214 kandidat): 121 berhenti di batas 24 langkah tanpa contoh beda; **93 berakhir karena Yosys berhenti tanpa putusan**. Satu sampel (`OX400 K3 Prob129…L20`) dicek: `Minisat::OutOfMemoryException` di langkah induksi 15, artinya batas memori 16 GB. Di X400, 65 dari 88 TAK-TAHU masuk jenis kedua. Jadi uji ini **mengganti batas waktu dengan batas memori**, bukan "Yosys dibiarkan sampai selesai".

### Kenapa tiga sel naik (bukan karena batas waktu Yosys)

- Mencabut batas waktu Yosys hanya bisa mengubah TAK-TAHU menjadi BEDA, sehingga jumlah benar hanya bisa turun. Ketiga sel justru naik, jadi penyebabnya bukan batas waktu formal.
- Tiga lolos-palsu resmi itu (dari `only_b` di `f6_report.json`) dinilai ulang di laptop dengan hakim resmi (batas 300 detik), dalam keadaan laptop tidak sibuk. **Ketiganya benar:**
  - S K3 `Prob135_m2014_q6b__case_value__L16`: SETARA dalam 1,2 detik.
  - X150 K4 `Prob142_lemmings2__logic_invert__L32`: TAK-TAHU di batas 24 langkah, 93 detik.
  - X400 K4 `Prob155_lemmings4__cmp_flip__L55`: TAK-TAHU karena batas 300 detik.
  - Stimulus baru lolos di ketiganya, di laptop maupun di DGX.
- Penyebab yang paling mungkin: **stimulus baru gagal karena batas waktu simulator** di `src/agent_c_validator.py` (beku): kompilasi 90 detik, simulasi 180 detik. Laporan resmi dijalankan dengan 4 worker sambil Tier O/R berjalan. Putusan per kandidat dari run resmi **tidak disimpan**, jadi penyebab ini tidak bisa dipastikan.
- Artinya ada **dua** sumber ketidakpastian yang bergantung waktu dinding: Yosys (300 detik) dan Icarus (90/180 detik).

### Uji utama dengan hakim ulang (ketahanan, bukan angka resmi)

| Uji | Resmi | Hakim ulang |
|---|---|---|
| K3 vs K1 S | +0,0 (2:2, p 1,0) | +2,5 (2:1, p 1,0) |
| K3 vs K1 X150 | +5,0 (p 0,625) | +5,0 (p 0,625) |
| K3 vs K1 X400 | +2,5 (p 1,0) | +2,5 (p 1,0) |
| K4 vs K1 S | +7,5 (p 0,25) | +7,5 (p 0,25) |
| K4 vs K1 X150 | +20,0 (9:1, p 0,0215) | +22,5 (9:0, p 0,0039; selang 9,8–36,8) |
| K4 vs K1 X400 | +12,5 (7:2, p 0,18) | +15,0 (7:1, p 0,0703; selang 5,0–25,7) |

- **Arah keenam uji tidak berubah.** K3 vs K1 tetap tidak terdeteksi di ketiga tier.
- Dengan hakim ulang, K4 vs K1 di X150 lolos koreksi Bonferroni untuk 6 uji (p 0,0039 < 0,0083). Hasil ini **tidak menggantikan** angka resmi, karena hakim ulang kebetulan lebih menguntungkan dan dipilih setelah hasil terlihat.
