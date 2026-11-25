# F3: Agent A v3 (25 November 2026)

Lokalisasi berbasis bukti simulasi (Blueprint v3 §4.2). Tanpa panggilan model.

## Desain (`src/agent_a_v3.py`)

- **Masukan hanya kode + log simulasi.** Dijaga `tests/test_agent_a_v3.py`: tanda tangan fungsi, dan tidak ada akses ke `data/injected`, `meta.json`, `_ref.sv`.
- **Fragmen** = satu `assign`, satu blok `always`/`initial`, atau satu deklarasi (parser `tools/stitch.py`). Deklarasi ikut jadi kandidat, karena 9 dari 737 bug ada di deklarasi.
- **Graf baca/tulis** per fragmen:
  - Yang ditulis = sisi kiri operator assignment **pertama** di tiap statement.
  - Deklarasi dengan inisialisasi (`wire e = {...};`) dibaca sebagai assignment.
  - Parser sendiri, bukan Yosys: 156/156 referensi dan 737/737 pasangan ter-parse, jadi uji pilihan "Yosys vs tokenizer" tidak diperlukan.
- **Kandidat** = irisan kerucut mundur semua output yang gagal (dibaca dari baris `Hint:` di log lengkap). Kalau irisannya kosong, dipakai gabungan.
- **Skor:** A1 Ochiai (tiap output = satu "tes"), A2 jarak ke output gagal terdekat, A4 lint. A3 (waktu) tidak dibangun.
- **Aturan lint L1–L4 ditetapkan sebelum melihat hasil:** blocking di blok ber-clock, nonblocking di blok kombinasional, sensitivity list tidak lengkap, label `case` ganda.

## Kebenaran graf

Dengan satu bug, fragmen bug harus ada di kerucut **setiap** output yang gagal.

| Set | Hasil |
|---|---|
| S (737) | **737/737** |
| X400 F1 (47) | **47/47** |
| X400_tune (386) | **386/386** |
| X400_heldout (238) | **238/238** |

Versi pertama hanya 717/737, karena deklarasi dengan inisialisasi tidak dihitung membaca apa-apa (Prob068 `wire enable = {q...}`, Prob156 `wire done_counting = ...`). Sudah diperbaiki sebelum penyetelan.

## Penyetelan (hanya dev)

- **Data:** `data/stitched/X400_tune`, berisi 386 pasangan dev di luar 48 pasangan F1 (`eval/a3_tune_x400_build.txt`, dari 411; 25 dibuang karena stimulus acak tidak memicu bug-nya).
  - Pasangan F1 tidak dipakai, karena hasil K1/K4-nya sudah diketahui.
  - Datanya tidak di-commit (37 MB). Bisa dibangun ulang secara deterministik dengan `python tools/build_tier_x.py --lines 400 --pairs-file eval/a3_tune_x400_build.txt --out data/stitched/X400_tune`.
- **Grid** {0; 0,5; 1; 2}³, tujuan MRR fragmen lalu Top-1 (`eval/agent_a_v3_tune.json`).
- **Puncaknya datar:** 21 kombinasi bernilai sama (MRR 0,921). Dipilih yang paling sederhana dengan lint = 0: **Ochiai 1, jarak 1, lint 0.**
- **Lint tidak menyumbang** (dengan lint 1: MRR 0,919), jadi bobotnya 0. Ini juga menghindari aturan yang mirip sidik jari operator.
- **Dibekukan** di commit `50072b9` (`eval/agent_a_v3_freeze.json`). `tests/test_agent_a_v3.py` gagal kalau `src/agent_a_v3.py` atau `tools/stitch.py` berubah setelah itu.

## Hasil

Top-k dan MRR di tingkat fragmen. Seri dihitung dengan urutan acak (peringkat harapan). "Penulis langsung" = fragmen yang langsung menulis output yang gagal, yaitu informasi yang sudah diterima K1 dari petunjuk testbench.

### Dev, X400_tune (386, dipakai menyetel)

| | Top-1 | Top-3 | MRR |
|---|---|---|---|
| v3 | 87,2% | 96,9% | 0,921 |
| v3 tanpa jarak | 81,6% | 94,2% | 0,884 |
| Kerucut saja | 50,4% | 76,6% | 0,660 |
| Penulis langsung | 67,5% | 82,6% | 0,761 |
| v1 | 27,7% | 43,5% | 0,396 |
| Acak | 1,2% | 3,6% | 0,060 |

### Heldout, dijalankan satu kali setelah dibekukan

**X400_heldout** (238 pasangan Prob128–156, filler dari dev; 34 dibuang saat build: 31 bug tidak terpicu stimulus acak, 3 spec tidak standar):

| | Top-1 | Top-3 | Top-5 | MRR | Kandidat (median baris) |
|---|---|---|---|---|---|
| **v3** | **58,8%** | **81,0%** | **92,5%** | **0,721** | 28 dari 253 (11%), bug selalu di dalamnya |
| v3 tanpa Ochiai | 58,8% | 80,2% | 92,1% | 0,717 | |
| v3 tanpa jarak | 48,4% | 73,9% | 88,0% | 0,643 | |
| Kerucut saja | 25,0% | 53,7% | 71,1% | 0,448 | |
| Penulis langsung | 44,4% | 54,9% | 58,7% | 0,517 | |
| v1 (regex) | 29,0% | 48,7% | 55,9% | 0,420 | |
| Acak | 1,2% | 3,6% | 6,0% | 0,060 | |

Tangga eskalasi untuk K3:

| Anak tangga | Peluang bug di dalamnya | Median baris |
|---|---|---|
| Fragmen ke-1 | 58,8% | 1 |
| Tiga teratas | 81,0% | 6 |
| Seluruh kerucut | 100% | 28 |
| Seluruh modul | 100% | 253 |

**S heldout** (272):

| | Top-1 | Top-3 | MRR | Top-1 baris |
|---|---|---|---|---|
| v3 | 59,3% | 79,0% | 0,717 | 28,9% |
| Penulis langsung | 55,9% | 70,4% | 0,670 | |
| **v1** | **71,7%** | **94,5%** | **0,833** | **48,9%** (angka resmi v1) |
| Acak | 29,3% | 57,6% | 0,488 | |

### Per operator, Top-1 fragmen heldout

| Operator | n (X400) | v3 | Penulis langsung | v1 | n (S) | v3 | v1 |
|---|---|---|---|---|---|---|---|
| `if_negate` | 61 | 0,37 | 0,27 | 0,56 | 68 | 0,42 | 0,94 |
| `logic_invert` | 52 | 0,79 | 0,60 | 0,00 | 54 | 0,80 | 0,80 |
| `cmp_flip` | 48 | 0,70 | 0,53 | 0,06 | 59 | 0,66 | 0,25 |
| `case_value` | 29 | 1,00 | 0,76 | 0,97 | 31 | 1,00 | 1,00 |
| `posedge_to_negedge` | 23 | 0,18 | 0,09 | 0,04 | 26 | 0,16 | 0,73 |
| `op_swap` | 18 | 0,47 | 0,40 | 0,06 | 25 | 0,58 | 0,56 |
| `width_truncate` | 5 | 0,00 | 0,00 | 0,40 | 5 | 0,00 | 1,00 |
| `nonblocking_to_blocking` | 2 | 0,50 | 0,50 | 0,00 | 4 | 0,25 | 1,00 |

## Cara membaca

1. **Di modul panjang, v3 jauh di atas v1** (Top-1 58,8% vs 29,0%) **dan di atas "penulis langsung"** (+14,4 poin Top-1, +26 poin Top-3). Jadi v3 memberi informasi lokasi yang belum dimiliki K1 dari petunjuk testbench.
2. **Di modul pendek, v1 menang.** Ini sudah diperkirakan blueprint §4.2: aturan v1 mengenali pola operator buatan kita sendiri, dan di modul pendek kerucutnya mencakup hampir seluruh modul.
3. **v3 lemah untuk bug yang jauh dari output** (`posedge_to_negedge` 18%, `if_negate` 37%, `width_truncate` 0%). Lapis jarak mengutamakan fragmen yang dekat ke output, sedangkan bug ini ada di register state atau deklarasi. Kerucutnya tetap selalu memuat bug, jadi anak tangga "seluruh kerucut" menutup kasus ini.
4. Heldout lebih sulit dari dev (Top-1 58,8% vs 87,2%), karena soal heldout lebih banyak FSM dan modulnya lebih besar (median 7 fragmen di S heldout vs 1 di dev). Split heldout memang bukan acak (FACTS §5).
5. Ochiai hampir tidak menyumbang di atas jarak; lint tidak menyumbang sama sekali.

## Reproduksi

```
python eval/agent_a_v3_eval.py cache --tier S          # dan X400, X400_tune, X400_heldout
python eval/agent_a_v3_eval.py soundness --tier S
python eval/agent_a_v3_eval.py tune --out eval/agent_a_v3_tune.json
python eval/agent_a_v3_eval.py eval --tier X400_heldout --split heldout   # butuh eval/agent_a_v3_freeze.json
```

## Pemeriksaan setelah hasil (25 November)

**Kontrol negatif** (X400_tune, dev, 386 pasangan; heldout tidak dipakai lagi): v3 diberi log simulasi milik pasangan lain.

| Log | Top-1 | Top-3 | MRR |
|---|---|---|---|
| Log yang benar | 87,2% | 96,9% | 0,921 |
| Log pasangan lain | 1,5% | 4,0% | 0,063 |
| Tanpa log | 1,2% | 3,6% | 0,060 |

Tanpa bukti yang benar, v3 jatuh ke tingkat tebak acak (1,2%). Jadi kemampuan v3 berasal dari membaca bukti simulasi, bukan dari kebocoran struktur atau posisi bug di modul rakitan.

**Kontaminasi heldout kecil yang harus diakui:**
- Uji kebenaran graf versi pertama dijalankan di semua 737 pasangan S, termasuk heldout.
- Kegagalannya (20 pasangan) mencakup Prob068 (dev, 8 pasangan) dan Prob156 (heldout, 12 pasangan).
- Perbaikannya generik (deklarasi dengan inisialisasi dihitung membaca) dan juga dipicu oleh soal dev Prob068. Tidak ada bobot atau aturan skor yang diubah karena heldout.
- Ke depan, uji kebenaran untuk pengembangan dijalankan hanya di dev.

**Batas tafsir:** angka absolut bergantung pada cara Tier X dirakit, yang dangkal (FACTS §9 no. 12). Perbandingan antar-metode di benchmark yang sama tetap sah.
