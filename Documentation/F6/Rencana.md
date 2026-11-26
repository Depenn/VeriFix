# F6: Eksperimen utama (rencana)

Ditulis 26 November 2026 malam, **sebelum** run pertama F6.

## Yang dibekukan

- Agent A: `50072b9`.
- Agent B + orchestrator: `2034914`.
- Daftar beku lengkap ada di FACTS §7 F4.
- Sampel dan hash: `eval/f6_benchmark_sha256.json` (commit `cea96fc`, Tier R diperbarui di `10ab8c0` sebelum run).

Setelah run pertama, perubahan apa pun pada berkas beku membatalkan angka F6 (blueprint §8 aturan 1).

## Model dan setelan

Sama dengan F1/K3/F4:

- `qwen3.8:latest`, digest `aaee06c39dcf`, dicek di awal setiap batch.
- Thinking mati, seed 42, temperatur 0.
- Anggaran 5 jawaban.
- Tangga K3 v1 `(1, 1, 2, 3, 4)`.
- Format edit + guard v2.
- Prompt: seluruh modul + log.

## Paket dan urutan (blueprint §6.4)

| Urutan | Paket | Pasangan | Tier | Kondisi | Hasil |
|---|---|---|---|---|---|
| 1 | Inti | `eval/f6_inti_pairs.txt` (40) | S, X150_heldout, X400_heldout | S: K0, K1, K3, K4; X: K1, K3, K4 | `results/v3/f6_inti/` |
| 2 | Tier O | `eval/f6_o_pairs.txt` (30) | OS, OX400 | K1, K3 | `results/v3/f6_o/` |
| 3 | Tier R | `eval/f6_r_pairs.txt` (16) | R | K1, K3 | `results/v3/f6_r/` |

- Paket berikutnya baru dimulai setelah paket sebelumnya tuntas (0 LIMIT).
- Di dalam satu paket, per pasangan semua tier dan kondisi dijalankan berurutan, supaya perubahan beban DGX terbagi rata.
- K0 hanya di Tier S. Ini termasuk daftar "tidak boleh dipotong": K0 minimal di Tier S.

```
python scripts/run_f1.py --pairs-file eval/f6_inti_pairs.txt --out results/v3/f6_inti --tiers S,X150_heldout,X400_heldout --conditions K0,K1,K3,K4
python scripts/run_f1.py --pairs-file eval/f6_o_pairs.txt --out results/v3/f6_o --tiers OS,OX400 --conditions K1,K3
python scripts/run_f1.py --pairs-file eval/f6_r_pairs.txt --out results/v3/f6_r --tiers R --conditions K1,K3
```

## Metrik (blueprint §6.2, ditetapkan sekarang)

- **Utama:** persentase **benar** (lolos testbench + lolos stimulus baru seed 7001–7003 + bukan BEDA formal) dalam anggaran, per kondisi × tier.
- **Sekunder:**
  - lolos;
  - lolos-palsu = lolos − benar;
  - PASS di jawaban pertama;
  - anak tangga PASS (K3);
  - PASS yang menyentuh baris bug;
  - jumlah jawaban;
  - token masuk/keluar;
  - detik.
- **Kurva dilusi:** benar menurut tier S → X150 → X400, satu garis per kondisi. Grafik utama F7.
- **Lokalisasi Agent A di run ini:** apakah fragmen peringkat 1 memuat baris bug di jawaban pertama. Ini dihitung dari rekaman (`ranges`), bukan dijalankan terpisah.

## Perbandingan yang direncanakan

Karena K2 dicoret di F5, **hanya dua yang tersisa**:

1. **K3 vs K1**, per tier.
2. **K4 vs K1**, per tier.

- Uji: McNemar eksak pada pasangan sumbang, metrik benar.
- Proporsi dilaporkan dengan selang Wilson 95%.
- Selisih dilaporkan dengan selang bootstrap klaster per soal (10.000 ulangan, seed 6000), karena ada 22 soal dan maksimal 2 pasangan per soal.
- Perbandingan lain (K3 vs K4, K0 vs K1, semua di Tier O/R, per operator) **eksploratif**.
- Tidak ada koreksi multiple comparison untuk dua perbandingan utama. Jumlahnya (2 × 3 tier) dilaporkan apa adanya.

## Aturan hitung (sama dengan F1, `src/repair_v3.py`)

- Gangguan layanan (error HTTP, timeout) tidak memakai anggaran, dan setelah 3 kali → `LIMIT`. Run diulang dengan `--resume`.
- Jawaban yang tidak bisa dipakai tetap memakai anggaran. Itu kegagalan model dan **tidak boleh diulang**.
- Satu run per pasangan × kondisi adalah angka utama.
- **Variasi model tidak diukur.** Dengan seed tetap dan temperatur 0, jawaban untuk prompt yang sama deterministik (replay F4/F5 identik), jadi pengulangan tidak menambah informasi. Seed lain akan menjadi eksperimen yang berbeda. Ini dicatat di keterbatasan.
- Semua run dilaporkan, termasuk yang gagal.

## Laporan

- Laporan dibuat oleh skrip dari berkas hasil: `scripts/f1_report.py` (sel, hakim akhir) ditambah skrip F6 untuk perbandingan, bootstrap, dan kurva.
- Skrip F6 boleh ditulis setelah run, karena metrik dan perbandingannya sudah ditetapkan di sini. Skrip itu tidak boleh menambah metrik atau perbandingan utama.
