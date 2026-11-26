| Lapis | Kondisi | N | Lolos | Benar | PASS jawaban ke-1 | Jawaban dipakai | Anak tangga PASS | Aturan (a) | Aturan (b) | LIMIT |
|---|---|---|---|---|---|---|---|---|---|---|
| meleset | K3 | 20 | 15 | 15 | 2 | 75 | 1: 2, 2: 5, 3: 7, 4: 1 | 0 | 0 | 0 |
| meleset | K3v2 | 20 | 13 | 13 | 2 | 73 | 1: 3, 2: 1, 3: 7, 4: 2 | 4 | 20 | 0 |
| meleset | K1 | 20 | 12 | 12 | 9 | 57 | None: 12 | 0 | 0 | 0 |
| kena | K3 | 20 | 17 | 17 | 15 | 35 | 1: 16, 2: 1 | 0 | 0 | 0 |
| kena | K3v2 | 20 | 17 | 17 | 15 | 35 | 1: 16, 2: 1 | 0 | 5 | 0 |
| kena | K1 | 20 | 15 | 15 | 14 | 41 | None: 15 | 0 | 0 | 0 |
| total | K3 | 40 | 32 | 32 | 17 | 110 | 1: 18, 2: 6, 3: 7, 4: 1 | 0 | 0 | 0 |
| total | K3v2 | 40 | 30 | 30 | 17 | 108 | 1: 19, 2: 2, 3: 7, 4: 2 | 4 | 25 | 0 |
| total | K1 | 40 | 27 | 27 | 23 | 98 | None: 27 | 0 | 0 | 0 |

| Lapis | Uji | Metrik | Hanya kiri | Hanya kanan | McNemar p |
|---|---|---|---|---|---|
| meleset | K3v2 vs K3 | lolos | 0 [] | 2 ['Prob127_lemmings1__if_negate__L23', 'Prob127_lemmings1__posedge_to_negedge__L22'] | 0.5 |
| meleset | K3v2 vs K3 | benar | 0 [] | 2 ['Prob127_lemmings1__if_negate__L23', 'Prob127_lemmings1__posedge_to_negedge__L22'] | 0.5 |
| meleset | K3v2 vs K1 | lolos | 4 ['Prob079_fsm3onehot__logic_invert__L13', 'Prob088_ece241_2014_q5b__posedge_to_negedge__L11', 'Prob119_fsm3__if_negate__L23', 'Prob120_fsm3s__if_negate__L23'] | 3 ['Prob060_m2014_q4k__if_negate__L11', 'Prob079_fsm3onehot__logic_invert__L12', 'Prob127_lemmings1__if_negate__L23'] | 1.0 |
| meleset | K3v2 vs K1 | benar | 4 ['Prob079_fsm3onehot__logic_invert__L13', 'Prob088_ece241_2014_q5b__posedge_to_negedge__L11', 'Prob119_fsm3__if_negate__L23', 'Prob120_fsm3s__if_negate__L23'] | 3 ['Prob060_m2014_q4k__if_negate__L11', 'Prob079_fsm3onehot__logic_invert__L12', 'Prob127_lemmings1__if_negate__L23'] | 1.0 |
| meleset | K3 vs K1 | lolos | 5 ['Prob079_fsm3onehot__logic_invert__L13', 'Prob088_ece241_2014_q5b__posedge_to_negedge__L11', 'Prob119_fsm3__if_negate__L23', 'Prob120_fsm3s__if_negate__L23', 'Prob127_lemmings1__posedge_to_negedge__L22'] | 2 ['Prob060_m2014_q4k__if_negate__L11', 'Prob079_fsm3onehot__logic_invert__L12'] | 0.4531 |
| meleset | K3 vs K1 | benar | 5 ['Prob079_fsm3onehot__logic_invert__L13', 'Prob088_ece241_2014_q5b__posedge_to_negedge__L11', 'Prob119_fsm3__if_negate__L23', 'Prob120_fsm3s__if_negate__L23', 'Prob127_lemmings1__posedge_to_negedge__L22'] | 2 ['Prob060_m2014_q4k__if_negate__L11', 'Prob079_fsm3onehot__logic_invert__L12'] | 0.4531 |
| kena | K3v2 vs K3 | lolos | 0 [] | 0 [] | 1.0 |
| kena | K3v2 vs K3 | benar | 0 [] | 0 [] | 1.0 |
| kena | K3v2 vs K1 | lolos | 2 ['Prob068_countbcd__if_negate__L15', 'Prob086_lfsr5__if_negate__L16'] | 0 [] | 0.5 |
| kena | K3v2 vs K1 | benar | 2 ['Prob068_countbcd__if_negate__L15', 'Prob086_lfsr5__if_negate__L16'] | 0 [] | 0.5 |
| kena | K3 vs K1 | lolos | 2 ['Prob068_countbcd__if_negate__L15', 'Prob086_lfsr5__if_negate__L16'] | 0 [] | 0.5 |
| kena | K3 vs K1 | benar | 2 ['Prob068_countbcd__if_negate__L15', 'Prob086_lfsr5__if_negate__L16'] | 0 [] | 0.5 |
| total | K3v2 vs K3 | lolos | 0 [] | 2 ['Prob127_lemmings1__if_negate__L23', 'Prob127_lemmings1__posedge_to_negedge__L22'] | 0.5 |
| total | K3v2 vs K3 | benar | 0 [] | 2 ['Prob127_lemmings1__if_negate__L23', 'Prob127_lemmings1__posedge_to_negedge__L22'] | 0.5 |
| total | K3v2 vs K1 | lolos | 6 ['Prob068_countbcd__if_negate__L15', 'Prob079_fsm3onehot__logic_invert__L13', 'Prob086_lfsr5__if_negate__L16', 'Prob088_ece241_2014_q5b__posedge_to_negedge__L11', 'Prob119_fsm3__if_negate__L23', 'Prob120_fsm3s__if_negate__L23'] | 3 ['Prob060_m2014_q4k__if_negate__L11', 'Prob079_fsm3onehot__logic_invert__L12', 'Prob127_lemmings1__if_negate__L23'] | 0.5078 |
| total | K3v2 vs K1 | benar | 6 ['Prob068_countbcd__if_negate__L15', 'Prob079_fsm3onehot__logic_invert__L13', 'Prob086_lfsr5__if_negate__L16', 'Prob088_ece241_2014_q5b__posedge_to_negedge__L11', 'Prob119_fsm3__if_negate__L23', 'Prob120_fsm3s__if_negate__L23'] | 3 ['Prob060_m2014_q4k__if_negate__L11', 'Prob079_fsm3onehot__logic_invert__L12', 'Prob127_lemmings1__if_negate__L23'] | 0.5078 |
| total | K3 vs K1 | lolos | 7 ['Prob068_countbcd__if_negate__L15', 'Prob079_fsm3onehot__logic_invert__L13', 'Prob086_lfsr5__if_negate__L16', 'Prob088_ece241_2014_q5b__posedge_to_negedge__L11', 'Prob119_fsm3__if_negate__L23', 'Prob120_fsm3s__if_negate__L23', 'Prob127_lemmings1__posedge_to_negedge__L22'] | 2 ['Prob060_m2014_q4k__if_negate__L11', 'Prob079_fsm3onehot__logic_invert__L12'] | 0.1797 |
| total | K3 vs K1 | benar | 7 ['Prob068_countbcd__if_negate__L15', 'Prob079_fsm3onehot__logic_invert__L13', 'Prob086_lfsr5__if_negate__L16', 'Prob088_ece241_2014_q5b__posedge_to_negedge__L11', 'Prob119_fsm3__if_negate__L23', 'Prob120_fsm3s__if_negate__L23', 'Prob127_lemmings1__posedge_to_negedge__L22'] | 2 ['Prob060_m2014_q4k__if_negate__L11', 'Prob079_fsm3onehot__logic_invert__L12'] | 0.1797 |

**Keputusan menurut aturan:** v1 (v1 lebih banyak benar-sendiri; v2 hasil negatif)
