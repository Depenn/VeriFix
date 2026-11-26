| Tier | Kondisi | N | Lolos | Benar | Benar 95% | Lolos-palsu | PASS ke-1 | Menyentuh bug | Jawaban | Token masuk (median) | Detik (median) | K3: top-1 memuat bug | K3: anak tangga PASS | LIMIT |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| OS | K1 | 30 | 20 | 20 | 0.49–0.81 | 0 | 16 | 20 | 77 | 1498 | 7.9 |  |  | 0 |
| OS | K3 | 30 | 19 | 19 | 0.46–0.78 | 0 | 5 | 19 | 114 | 4338 | 13.3 | 12 | {1: 7, 2: 1, 3: 8, 4: 3} | 0 |
| OX400 | K1 | 30 | 12 | 12 | 0.25–0.58 | 0 | 11 | 12 | 103 | 82668 | 43.0 |  |  | 0 |
| OX400 | K3 | 30 | 14 | 13 | 0.27–0.61 | 1 | 8 | 13 | 111 | 81426 | 82.6 | 12 | {1: 8, 2: 2, 3: 3, 4: 1} | 0 |

**Perbandingan utama (benar)**

| Tier | Uji | Benar | Selisih (poin) | Selang bootstrap klaster 95% | Hanya kiri | Hanya kanan | McNemar p |
|---|---|---|---|---|---|---|---|
| OS | K3 vs K1 | 19 vs 20 / 30 | -3.3 | -20.6 s.d. 13.8 | 2 | 3 | 1.0 |
| OX400 | K3 vs K1 | 13 vs 12 / 30 | 3.3 | -10.7 s.d. 18.5 | 3 | 2 | 1.0 |

**Eksploratif (benar)**

| Tier | Uji | Benar | Selisih (poin) | Selang bootstrap klaster 95% | Hanya kiri | Hanya kanan | McNemar p |
|---|---|---|---|---|---|---|---|

**Kurva dilusi (% benar)**

| Kondisi | OS | OX400 |
|---|---|---|
| K1 | 66.7 | 40.0 |
| K3 | 63.3 | 43.3 |
