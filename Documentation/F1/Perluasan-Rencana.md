# F1 perluasan: K1 vs K4 di 27 pasangan cadangan X400

Ditulis 25 November 2026, **setelah** melihat hasil F1 dan **sebelum** run perluasan. Disetujui user.

## Kenapa

Di F1, X400 menghasilkan K4 20/20 vs K1 17/20: selisih 15 poin, tepat di ambang Gerbang H, berasal dari 3 pasangan (McNemar p = 0,25). Agent A v3 (F3) butuh 3–4 hari kerja dan nilainya bergantung pada sinyal ini. Perluasan ini **pasca-hasil**, jadi tidak boleh mengubah keputusan Gerbang H.

## Aturan

- **Sampel:** semua pasangan cadangan F1 yang lolos pemeriksaan Tier X400. `eval/f1_ext_pairs.txt` = `eval/f1_reserve.txt` tanpa `Prob106_always_nolatches__case_value__L13` (dibuang saat build). 27 pasangan, tidak ada yang dipilih manual.
- **Kondisi:** K1 dan K4 di X400 saja.
- **Yang sama dengan F1:** model (`qwen3.8:latest`, digest `aaee06c39dcf`), thinking mati, seed 42, temperatur 0, prompt, guard v2 (setelah koreksi uji coba), anggaran 5 jawaban, aturan hitung.
- **Hasil:** `results/v3/f1_ext/`.
- **Pelaporan:** 27 pasangan dilaporkan terpisah, lalu digabung dengan F1 menjadi 47. Metrik: lolos, PASS di jawaban pertama, PASS yang menyentuh baris bug, McNemar eksak K4 vs K1, dan hakim akhir.
- **Gerbang H tidak dibuka ulang** (tetap "lanjut"). Hasil ini hanya menentukan urutan berikutnya:

| Gabungan 47 pasangan | Urutan berikutnya |
|---|---|
| K4 − K1 ≥ 10 poin | F3 (Agent A v3) langsung |
| K4 − K1 < 10 poin | X800 dan/atau varian dengan bug yang tidak langsung menulis output, sebelum F3 |

Ambang 10 poin dipilih sebelum run: setengah dari jarak antara ambang Gerbang H (15) dan nol masih dianggap "ada ruang". Ambang ini hanya mengatur prioritas, bukan klaim riset.

## Perintah

```
python scripts/run_f1.py --pairs-file eval/f1_ext_pairs.txt --out results/v3/f1_ext --tiers X400 --conditions K1,K4
python scripts/f1_report.py --out results/v3/f1_ext
```
