# F1 perluasan: hasil (25 November 2026)

Aturan: `Documentation/F1/Perluasan-Rencana.md` (commit `41f86d0`, sebelum run). Split dev, **bukan akurasi**.

## Run

- 27 pasangan cadangan × K1/K4 di X400, 54 run. 0 gangguan layanan, 0 `LIMIT`.
- Model dan setelan sama dengan F1.
- Hasil: `results/v3/f1_ext/` (`summary.csv`, `report.md`). Log: `results/v3_f1_ext_run.log`.

## Hasil

| | K1 | K4 | Selisih | Hanya K4 / hanya K1 | McNemar p |
|---|---|---|---|---|---|
| F1 (20 pasangan) | 17 | 20 | 15,0 poin | 3 / 0 | 0,25 |
| Perluasan (27 pasangan) | 24 | 26 | 7,4 poin | 3 / 1 | 0,625 |
| **Gabungan (47 pasangan)** | **41** | **46** | **10,6 poin** | **6 / 1** | **0,125** |
| PASS di jawaban pertama, gabungan | 38 | 45 | 14,9 poin | | |

Hakim akhir (perluasan):
- Semua yang lolos juga lolos stimulus baru.
- Formal selalu TAK-TAHU (X400).
- Teks sama persis dengan referensi: K1 20/24, K4 23/26. Sisanya tidak terbantah.

## Kegagalan

| Pasangan | Kondisi | Yang terjadi |
|---|---|---|
| `Prob121_2014_q3bfsm__if_negate__L13` | K1 | Salah lokasi di semua jawaban (282, 426, 374/376). Bug tidak langsung menulis output yang gagal |
| `Prob111_fsm2s__cmp_flip__L26` | K1 | Edit pertama di baris 169 (salah) menurunkan mismatch 802 → 780, jadi diterima, dan percobaan berikutnya bekerja di atas kode yang sudah tercemar. Akhirnya menyentuh baris bug, tetap 22 mismatch |
| `Prob079_fsm3onehot__logic_invert__L11` | K1 | Menemukan baris bug (175), perbaikannya salah |
| `Prob028_m2014_q4a__if_negate__L9` | **K4** | Mengedit baris yang benar (398–399), perbaikannya salah, lalu gagal compile. Bukan masalah lokasi |

## Keputusan urutan (aturan dari Perluasan-Rencana)

Gabungan 47 pasangan: **K4 − K1 = 10,6 poin ≥ 10** → **F3 (Agent A v3) langsung.**

Yang harus ditulis bersama keputusan ini:
- Selisih di 27 pasangan baru (7,4 poin) lebih kecil dari di F1 (15 poin). Estimasi gabungan ±10 poin lebih bisa dipercaya daripada angka F1 saja.
- Arahnya konsisten (6 pasangan hanya lolos di K4, 1 hanya di K1), tapi **tidak signifikan** (p = 0,125).
- Keputusan ini lagi-lagi tipis di atas ambang.
- Selisih di jawaban pertama lebih besar (14,9 poin). Ini cocok dengan pengamatan bahwa jawaban ulang sering identik (FACTS §9 no. 13).
