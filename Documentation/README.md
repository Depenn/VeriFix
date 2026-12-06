# VeriFix: ringkasan untuk presentasi semester 1

> Sumber: `Documentation/Report-Semester1-draft.md` (disingkat "Laporan"), tabel `Documentation/F7/tables/`,
> dan data per-run `results/v3/f6_inti/summary.csv` (khusus §5). Semua angka = F6 held-out resmi (27 Nov 2026).
> Kalau angka di sini berbeda dari `VERIFIX-FACTS.md`, FACTS yang benar.

---

## 1. Dataset

### 1.1 Apakah cuma VerilogEval (156 soal)?

**Tidak.** Ada dua sumber:

| Sumber | Dipakai untuk | Jumlah |
|---|---|---|
| **VerilogEval v2** (156 soal: spec + kode referensi + testbench) | Tier S, X150, X400 (inti) dan Tier O | 737 pasangan inti, 950 pasangan Tier O |
| **CirFix benchmark** (ASPLOS 2022, lisensi MIT) | Tier R: bug yang ditanam **manusia** | 16 skenario (dari 21 skenario satu-modul; 5 gugur uji kelayakan) |

**Kenapa VerilogEval?** (alasan teknis; Laporan tidak menuliskannya eksplisit)
- Tiap soal punya **spesifikasi bahasa alami**: dibutuhkan untuk prompt dan untuk K0 (regenerate dari spec).
- Tiap soal punya **kode referensi yang benar**: dibutuhkan untuk menyuntik bug secara terkontrol,
  membuat testbench diferensial, dan hakim akhir (ekuivalensi formal Yosys melawan referensi).
- Benchmark publik yang dikenal di riset LLM-untuk-Verilog, jadi bisa dibandingkan dan direproduksi.

**Kenapa tidak VerilogEval saja?** Tiga kelemahan VerilogEval, tiga tambahan:

| Kelemahan VerilogEval | Tambahan |
|---|---|
| Modulnya pendek (median 38 baris), padahal pertanyaan riset adalah "apakah lokasi makin membantu kalau modul makin panjang?" | **X150 / X400**: bug yang sama dijahit (*stitched*) ke modul datar 150 / 400 baris |
| Bug buatan mesin dengan 12 operator yang juga dipakai untuk men-tuning Agent A | **Tier O**: 6 operator mutasi baru yang tidak pernah dipakai membangun atau men-tuning Agent A |
| Bug sintetis (satu token) | **Tier R**: bug buatan manusia dari CirFix |

Dikeluarkan: 4 soal "debug" VerilogEval yang menaruh kode di dalam spec-nya (bocor), dijaga oleh tes.

### 1.2 Apa saja yang dibuat dari dataset itu?

| Artefak | Isi | Ukuran bug |
|---|---|---|
| **Tier S** | Soal VerilogEval asli + **1 bug disuntik** (mutasi satu token di satu baris) | 1 baris |
| **Tier X150 / X400** | Bug Tier S yang sama, modulnya digabung dengan modul referensi soal lain, nama sinyal dinetralkan, urutan fragmen diacak (seed tetap), testbench diferensial baru | 1 baris di dalam 1 fragmen, modul 152–187 / 418–462 baris |
| **Tier O (OS, OX400)** | 6 operator baru satu baris, versi S dan 400 baris | 1 baris |
| **Tier R** | Defek CirFix | 12 dari 16 kunci jawaban ≤ 5 baris; modul 16–102 baris |

Pasangan X150/X400 hanya masuk kalau lolos 4 cek: referensi vs dirinya 0 mismatch; kode rusak gagal;
mengganti *hanya* fragmen target dengan versi benar memberi 0 mismatch; hanya output target yang mismatch.

**Operator mutasi inti (12 operator, 11 menghasilkan bug; 737 pasangan):**

| Operator | Pasangan | Operator | Pasangan |
|---|---|---|---|
| `logic_invert` (tambah `~`) | 169 | `width_truncate` | 17 |
| `case_value` | 137 | `nonblocking_to_blocking` | 7 |
| `if_negate` (balik kondisi `if`) | 131 | `paren_drop` | 4 |
| `cmp_flip` (balik perbandingan) | 96 | `sens_drop` (sensitivity list) | 4 |
| `op_swap` | 94 | `initial_value` | 3 |
| `posedge_to_negedge` | 75 | `blocking_to_nonblocking` | 0 |

**Operator Tier O (6 operator, 950 pasangan):** `var_swap` 316, `const_off_by_one` 246, `state_target_swap` 174,
`branch_swap` 131, `bit_index_shift` 45, `reset_value` 38.

### 1.3 Kode rusak digolongkan berdasarkan apa?

Ada **4 variabel (sumbu)**:

| Variabel | Nilai | Jumlah |
|---|---|---|
| 1. **Panjang modul (tier)** | S (≈38 baris), X150 (≈171), X400 (≈443) | 3 |
| 2. **Jenis bug** | 12 operator inti, 6 operator O, defek manusia (R) | 12 + 6 operator, plus defek manusia (R) |
| 3. **Split** | dev (Prob001–127, untuk tuning) vs held-out (Prob128–156, hanya untuk uji) | 2 |
| 4. **Kondisi lokasi (K)** | K0, K1, K3, K4 (K2 dicoret) | 4 |

Sel yang benar-benar dijalankan di F6 (held-out, sampel beku sebelum run):

| Paket | Tier | Pasangan | Kondisi | Run |
|---|---|---|---|---|
| Inti | S | 40 (dari 22 soal, seed 5150) | K0, K1, K3, K4 | 160 |
| Inti | X150, X400 | 40 yang sama | K1, K3, K4 | 240 |
| Tier O | OS, OX400 | 30 (5 per operator) | K1, K3 | 120 |
| Tier R | R | 16 | K1, K3 | 32 |
| **Total** | | | | **552 run, 0 `LIMIT`** |

---

## 2. Arsitektur pipeline (Blueprint v3)

**Singkatnya:** cari dulu di mana bugnya (A), suruh LLM mengedit hanya daerah itu (B), cek di simulator (C),
ulangi maksimal 5 balasan; lalu hakim terpisah memutuskan apakah perbaikan yang lolos benar-benar *benar*.

- **Agent A (lokalisasi, tanpa LLM).** Input hanya kode rusak + log simulasi. Telusuri mundur dari output yang
  mismatch lewat assignment → *kerucut* (cone) fragmen yang bisa memengaruhinya. Fragmen diberi skor
  suspiciousness gaya Ochiai + jarak. Di-tuning pada 386 pasangan dev, dibekukan (`50072b9`).
- **Agent B (LLM, Qwen3.8 27B lokal, temperature 0).** Melihat modul utuh bernomor + spec + umpan balik simulator.
  Menjawab dengan blok `EDIT a-b / OLD / NEW / END`. Lokasi **hanya membatasi baris yang boleh diedit**, bukan
  isi prompt. Maksimal 5 baris berubah per balasan.
- **Agent C (validator).** Icarus Verilog 13.0 → pass/fail, jumlah mismatch, output mana yang gagal.
  Hash testbench dan referensi dicek sebelum/sesudah (anti-tamper).
- **Loop.** Simpan kandidat terbaik, rollback yang lebih buruk, berhenti di PASS atau setelah 5 balasan.
  Di K3 daerah edit melebar bertahap (*ladder*): balasan 1–2 top-1 fragmen → 3 top-3 → 4 seluruh kerucut → 5 seluruh modul.
- **Hakim akhir (tidak pernah memberi umpan balik ke loop).** Benar = lolos testbench **dan** lolos stimulus acak
  baru (seed 7001–7003) **dan** Yosys 0.66 tidak menemukan perbedaan (`sat -tempinduct`, ≤ 24 langkah).

Catatan koreksi istilah: **Yosys dipakai oleh hakim akhir, bukan oleh Agent A.** Agent A v3 = kerucut + Ochiai + jarak.

```mermaid
flowchart LR
    IN[Kode rusak + testbench] --> SIM0[Simulasi awal<br/>Icarus]
    SIM0 -->|log mismatch| A[Agent A<br/>kerucut + Ochiai]
    A -->|daerah edit| B[Agent B<br/>LLM, blok EDIT]
    B --> C[Agent C<br/>Icarus + anti-tamper]
    C -->|FAIL, balasan < 5<br/>umpan balik| B
    C -->|PASS| J[Hakim akhir<br/>stimulus baru + Yosys]
    J --> OUT{Benar / false pass}
```

```mermaid
mindmap
  root((VeriFix v3))
    Agent A: lokalisasi
      Input: kode rusak + log simulasi
      Kerucut dari output yang mismatch
      Skor Ochiai + jarak
      Beku 50072b9
    Agent B: perbaikan
      Qwen3.8 27B, temp 0, seed 42
      Blok EDIT OLD/NEW
      Maks 5 baris per balasan
      Lokasi = batas edit, bukan isi prompt
    Agent C: validasi
      Icarus Verilog 13.0
      Anti-tamper hash
      Loop maks 5 balasan, rollback
    Ladder K3
      top-1, top-3, kerucut, modul
    Hakim akhir
      Testbench
      Stimulus acak baru 3 seed
      Yosys ekuivalensi formal
    Benchmark
      S / X150 / X400
      Tier O operator baru
      Tier R CirFix
```

---

## 3. Grafik K0–K4: % lolos dan % benar

![K0–K4 lolos vs benar](readme_figures/k_pass_correct.png)

Grafik dibuat oleh `python scripts/readme_k_chart.py`; angka dari `F7/tables/t2_core_cells.md`.

| Kondisi (koreksi definisi) | S lolos / benar | X150 lolos / benar | X400 lolos / benar |
|---|---|---|---|
| **K0** regenerate dari spec saja (modul ditulis ulang dari nol) | 62.5 / 62.5 | — | — |
| **K1** tanpa lokasi (boleh edit seluruh modul) | 92.5 / 90.0 | 70.0 / 70.0 | 67.5 / 67.5 |
| **K2** lokalisasi regex statis (= Agent A **v1**, bukan v2) | dicoret | dicoret | dicoret |
| **K3** Agent A **v3** (kerucut + Ochiai + ladder) | 92.5 / 90.0 | 75.0 / 75.0 | 70.0 / 70.0 |
| **K4** lokasi oracle (fragmen yang memuat bug) | 97.5 / 97.5 | 92.5 / 90.0 | 82.5 / 80.0 |

Koreksi atas definisi di pertanyaan:
- **K2 tidak punya angka repair.** Dicoret sebelum run karena tidak ada di loop yang dibekukan. Regex itu Agent A v1
  (tidak ada "v2"). Perbandingan regex vs v3 hanya ada **offline** (akurasi lokalisasi, F3): di X400 top-1 v3 58.8%
  vs regex 29.0%; di S regex justru menang 71.7% vs 59.3%.
- **K0 hanya di Tier S.**

Cara membaca:
- Makin panjang modul, makin turun di semua kondisi (K1: 90.0 → 70.0 → 67.5).
- K3 vs K1: +0.0 / +5.0 / +2.5 poin, McNemar p ≥ 0.6 → **tidak terdeteksi ada manfaat**.
- K4 vs K1: +7.5 / +20.0 / +12.5 poin; hanya X150 p = 0.0215, tidak lolos koreksi Bonferroni (0.05/6).
- Selisih lolos dan benar = *false pass*: total 5 dari 402 run yang lolos.

---

## 4. Waktu dan token: K0, K1, K3 pada kasus tersulit

K0 hanya ada di Tier S, jadi dipilih **modul Tier S terpanjang** di sampel F6:
`Prob156_review2015_fancytimer`, 78 baris, bug `cmp_flip` di baris 50.

| Kondisi | Hasil | Balasan | Token input | Token output | Waktu (s) |
|---|---|---|---|---|---|
| K0 regenerate | **FAIL** | 5 (habis) | 7,365 | 12,300 | 371.6 |
| K1 tanpa lokasi | PASS | 1 | 1,830 | 46 | 6.4 |
| K3 Agent A | PASS | 1 | 1,839 | 46 | 6.4 |
| *Bug yang sama di X400:* K1 | PASS | 2 | 33,665 | 180 | 42.3 |
| *Bug yang sama di X400:* K3 | PASS | 1 | 16,846 | 66 | 21.2 |

Kasus yang paling sulit untuk K1 dan K3 sekaligus: `Prob155_lemmings4`, bug `if_negate` di baris 30 (60 baris di S).

| Tier | K0 | K1 | K3 | K4 (pembanding) |
|---|---|---|---|---|
| S | FAIL, 5 bls, 8,528 tok, 216.8 s | PASS, 1 bls, 1,810 tok, 5.6 s | PASS, 4 bls, 7,733 tok, 71.5 s | PASS, 1 bls, 1,817 tok |
| X150 | — | FAIL, 5 bls, 33,081 tok, 287.1 s | FAIL, 5 bls, 33,259 tok, 76.1 s | PASS, 1 bls, 6,468 tok, 9.2 s |
| X400 | — | FAIL, 5 bls, 81,952 tok, 116.4 s | FAIL, 5 bls, 83,198 tok, 93.8 s | PASS, 1 bls, 16,349 tok, 20.7 s |

(tok = token input. Sumber: `results/v3/f6_inti/summary.csv`.)

Pesan untuk slide:
- K0 mahal dan gagal: menulis ulang seluruh modul butuh ~12 ribu token output dan tetap salah.
- Mengedit itu murah kalau langsung kena: 1 balasan, < 2 ribu token.
- Di lemmings4, lokasi **yang benar** (K4) menyelesaikan dalam 1 balasan, sedangkan K1 dan K3 menghabiskan 5 balasan
  dan ~80 ribu token lalu gagal. Ini contoh konkret "kualitas lokasi adalah bottleneck".

Peringatan:
- Waktu dinding dipengaruhi beban DGX (mesin bersama). Token lebih bisa dipercaya daripada detik.
- K0 hanya bergantung pada spec, jadi dua pasangan dari soal yang sama memberi prompt dan token identik.
  Untuk fancytimer, bug `if_negate` di soal yang sama mencatat 7.5 s dengan token persis sama
  (kemungkinan cache); yang ditulis di atas adalah angka yang lebih besar (371.6 s; lemmings4 216.8 s vs 41.4 s).
- Ini satu contoh, bukan rata-rata. Median per sel ada di `F7/tables/t2_core_cells.md`
  (K3 butuh 1.3–2× waktu K1; token input K3 tidak lebih hemat).

---

## 5. Poin lain yang sebaiknya masuk presentasi

Urut dari yang paling penting:

1. **Pertanyaan riset + jawaban satu kalimat.** "Apakah memberi tahu LLM lokasi bug membantu, dan makin membantu
   di modul panjang?" → Lokasi *yang benar* membantu (K4), lokalisasi kami belum (K3 ≈ K1).
2. **"Lolos" ≠ "benar": hakim akhir.** Tunjukkan 3 syarat benar dan contoh false pass (`Prob153_gshare`: lolos
   testbench dan stimulus baru, tapi Yosys DIFFERENT). Ini pembeda dari banyak paper.
3. **Akurasi Agent A di dalam loop**: daerah pertama memuat bug hanya 60% (inti), 40% (operator baru), 87.5% (CirFix).
   Ini menjelaskan kenapa K3 tidak menang. Gap K3–K4 (−7.5 / −15.0 / −10.0 poin) = nilai lokasi yang belum terpakai.
4. **Prediksi yang gagal, dilaporkan jujur.** RQ4 (hemat token ≥ 50%) terbantah karena prompt selalu berisi modul
   utuh; RQ1 untuk K3 tidak terpenuhi. Dosen biasanya menghargai ini.
5. **Integritas eksperimen**: pra-registrasi (aturan di-commit sebelum run), kode beku dengan hash commit,
   held-out tidak disentuh saat tuning, kunci jawaban tidak pernah masuk prompt (dijaga tes), replay 719 run identik.
6. **Sejarah v1 → v3 (1 slide).** Audit menemukan 3 masalah validitas + agen CLI bisa membaca kunci jawaban,
   jadi semua angka v1 dibuang. Menunjukkan kenapa desain v3 seketat ini.
7. **Ancaman validitas**: bug sintetis satu token, modul panjang hasil jahitan (bukan IP nyata), N = 40
   (hanya mendeteksi efek ≈ ±20 poin), satu model, formal sering UNKNOWN di modul panjang.
8. **Posisi terhadap paper lain** (dari `F7/Kutipan.md`): CirFix 16/32 benar; ARSP 97.9% bug berada dalam satu
   fragmen (mendukung ide edit kecil). Jangan bandingkan angka Tier R dengan CirFix secara langsung.
9. **Rencana semester 2**: demo FPGA emergency brake (buggy vs hasil VeriFix); arah riset: perbaiki kualitas
   lokalisasi, uji *context reduction* (desain yang sebenarnya dibutuhkan RQ4), benchmark bug nyata.
10. **Satu contoh repair nyata (sebelum/sesudah)**: tampilkan diff 1 baris dari salah satu run. Membuat semuanya konkret.
