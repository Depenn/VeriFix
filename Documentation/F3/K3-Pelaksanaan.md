# Uji K3 cepat (dev): hasil

Dijalankan 25–26 November 2026 sesuai `K3-Rencana.md` (aturan di-commit sebelum run, commit `13e00f3`). Tidak ada aturan yang diubah selama run.

## Run

- 47 pasangan X400 dev, dengan model, digest, seed, guard, dan anggaran yang sama dengan F1.
- Agent A v3 yang dibekukan (`50072b9`).
- Hasil ada di `results/v3/k3_dev/`, log di `results/v3_k3_dev_run.log`.
- DGX jauh lebih lambat dari saat F1: median 170 s per pasangan, padahal di F1 23 s. Prompt-nya sama panjang (±17.800 token), jadi kemungkinan beban DGX dari pengguna lain. Ini tidak memengaruhi hasil, karena tidak ada batas waktu per pasangan dan tidak ada timeout.

## Hasil utama (pasangan sama, N = 47)

| Kondisi | Lolos | PASS di jawaban ke-1 | PASS menyentuh baris bug | Benar (hakim akhir) |
|---|---|---|---|---|
| K1 tanpa lokasi (F1) | 41 | 38 | 41 | 41 |
| **K3 Agent A v3 + tangga** | **45** | **39** | 45 | 45 |
| K4 lokasi orakel (F1) | 46 | 45 | 46 | 46 |

- **K3 vs K1:**
  - 5 pasangan hanya lolos di K3: Prob079, Prob080, Prob099, Prob109, Prob111.
  - 1 pasangan hanya lolos di K1: Prob028.
  - McNemar eksak p = 0,22.
- **K3 vs K4:**
  - 0 pasangan hanya lolos di K3, 1 pasangan hanya lolos di K4 (Prob121).
  - p = 1.
- **Selisih K1 → K4 sebanyak 5 pasangan; K3 menutup 4 di antaranya.** Ini dev dan N kecil, jadi hanya arah, bukan bukti.
- **Anak tangga tempat PASS tercapai:**
  - Anak tangga 1 (fragmen peringkat 1): 40.
  - Anak tangga 2 (tiga teratas): 2.
  - Anak tangga 3 (kerucut): 1.
  - Anak tangga 4 (seluruh modul): 2.
- **Fragmen peringkat 1 memuat baris bug di 41 dari 47 pasangan (87%).** Angka ini cocok dengan Top-1 tuning dev (87,2%) dan lebih tinggi daripada heldout X400 (58,8%). Ke-47 pasangan ini dev, jadi di data baru angkanya mungkin lebih rendah.
- **Hakim akhir (`results/v3/k3_dev/report.md`):** 45/45 kandidat yang lolos juga lolos stimulus baru (seed 7001–7003), dan tidak ada yang BEDA. Formal selalu TAK-TAHU di X400.
  - 41/45 teksnya sama persis dengan referensi (spasi dan nama modul diabaikan).
  - Prob056 dan Prob065 hanya beda penulisan yang jelas setara: tanda kurung pada `a&~b | ~c&b`, dan `~&{a,b,c,d}` = `~(a&b&c&d)`.
  - Prob070 (`1'bx` disederhanakan) dan Prob118 (`=` jadi `<=` di reset) tidak terbantah, belum terbukti benar. Keduanya sama dengan F1.
- **Seri di peringkat 1:** 44 pasangan tidak ada seri, 2 pasangan seri 2 fragmen, 1 pasangan seri 4 fragmen.

## Biaya lokalisasi yang salah

**Di jawaban pertama, K3 hampir tidak lebih baik daripada K1 (39 vs 38).** Ada dua efek yang saling meniadakan:

- **Agent A membantu (5 pasangan).** K3 lolos di jawaban pertama, K1 tidak: Prob039, Prob079, Prob099, Prob109, Prob111.
- **Agent A menghambat (4 pasangan).** K1 lolos di jawaban pertama, K3 tidak: Prob034, Prob060, Prob074, Prob119.
  - Keempatnya `posedge_to_negedge`, yaitu operator terlemah Agent A di F3 (Top-1 heldout 18%).
  - Fragmen peringkat 1 salah, dan model dikurung di sana.
  - Tangga tetap menyelamatkan keempatnya, tapi butuh 3–5 jawaban.

**Sinyal yang terbuang:**

- **Di Prob034 dan Prob074, jawaban pertama model mencoba mengedit baris bug yang sebenarnya** (361 dan 222). Guard menolaknya karena di luar fragmen dari Agent A.
- **Di Prob121, baris bug (302) sudah termasuk di anak tangga 3 (301–304)**, tapi model menjawab dengan edit yang tidak mengubah apa-apa. Hasilnya tetap gagal.
- **Prob028 gagal di K3 dan K4, tapi lolos di K1.**
  - Di jawaban 1–2, fragmen yang dibatasi memuat bug (397–402), dan editnya diterima sebagai "lebih baik".
  - Setelah itu kode terbaik terkunci di kandidat setengah jadi.
  - K1 lolos di jawaban ke-2 dengan mengedit baris yang sama (398–399, di dalam fragmen).
  - Jadi bedanya bukan wilayah, tapi jawaban model yang berubah karena kalimat lokasi di prompt. Ini variasi model, bukan efek lokasi.

## Akibatnya untuk tangga F4 (usulan, belum diputuskan)

1. **Edit di luar wilayah dipakai sebagai sinyal, bukan sekadar ditolak.**
   - Kalau model mencoba mengedit di luar wilayah, langsung naik anak tangga.
   - Atau tambahkan fragmen yang ingin diedit model ke wilayah yang boleh diedit, kalau fragmen itu ada di kerucut output yang gagal.
2. **Naik lebih cepat kalau jawaban mengulang.** Dengan temperatur 0, jawaban ke-2 di anak tangga 1 sering sama dengan jawaban pertama (Prob119, Prob121, Prob080).
3. **Hati-hati untuk bug di sisi clock.**
   - Agent A lemah untuk `posedge_to_negedge`.
   - Pertimbangkan memasukkan blok `always` ber-clock di kerucut sebagai kandidat anak tangga 1.
   - **Tapi aturan apa pun harus ditulis sebelum dilihat datanya.** Ke-47 pasangan ini sudah dipakai, jadi tangga F4 harus diuji di pasangan lain.

## Keterbatasan

- Data dev, dan pasangan F1 juga sumber pilihan tangga ini. Hasil ini tidak boleh jadi klaim akhir.
- K1/K4 dijalankan 25 Nov dan K3 25–26 Nov. Modelnya sama (digest dicek di awal batch). Dengan seed 42 dan temperatur 0, jawabannya deterministik untuk prompt yang sama, tapi prompt K3 berbeda kalimat lokasinya.
- Hakim akhir di X400: formal selalu TAK-TAHU (F2), jadi "benar" di sini berarti lolos + lolos stimulus baru + tidak BEDA.
