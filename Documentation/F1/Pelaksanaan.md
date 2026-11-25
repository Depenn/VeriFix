# F1: Eksperimen nol, hasil (25 November 2026)

Aturan: `Documentation/F1/Rencana.md` (di-commit sebelum panggilan model pertama, termasuk koreksi guard dari uji coba). Semua angka di sini dari split **dev** dan dipakai untuk **Gerbang H**, bukan akurasi VeriFix.

## Mesin dan run

- `qwen3.8:latest`, digest `aaee06c39dcf`, di Ollama bersama DGX lewat tunnel 11435.
- Thinking mati, seed 42, temperatur 0, backend `http`.
- 20 pasangan dev (`eval/f1_pairs.txt`). 100 run, **0 gangguan layanan, 0 timeout, 0 `LIMIT`**.
- Panggilan jauh lebih cepat dari perkiraan: median 2,5 s per pasangan di S, 23 s di X400 (prompt ±17.400 token).
- Hasil: `results/v3/f1/` (`summary.csv`, `report.md`, `report.json`). Log: `results/v3_f1_run.log`.

## Hasil utama

| Tier | Kondisi | Lolos | Selang 95% | Benar | PASS di jawaban ke-1 | PASS menyentuh baris bug | Jawaban ditolak / total |
|---|---|---|---|---|---|---|---|
| S | K0 `regen` (run pertama, loop salah, lihat bawah) | 12/20 | 0,39–0,78 | 12 | 11 | – | 0/53 |
| S | **K0 `regen` (loop diperbaiki)** | **16/20** | 0,58–0,92 | 16 | 11 | – | 0/41 |
| S | K1 `tanpa-lok` | 20/20 | 0,84–1,00 | 20 | 20 | 20 | 0/20 |
| S | K4 `orakel` | 20/20 | 0,84–1,00 | 20 | 20 | 20 | 0/20 |
| X400 | K1 `tanpa-lok` | **17/20** | 0,64–0,95 | 17 | 16 | 17 | 6/34 |
| X400 | K4 `orakel` | **20/20** | 0,84–1,00 | 20 | 19 | 20 | 0/21 |

- **Tidak ada lolos-palsu yang terdeteksi.** Semua kandidat yang lolos juga lolos stimulus baru (seed 7001–7003), dan tidak ada yang BEDA. Kekuatan buktinya beda per tier:
  - **S:** terbukti SETARA secara formal untuk K0 15/16, K1 19/20, K4 19/20; sisanya TAK-TAHU (angka K0 dari `results/v3/f1_k0fix/report.json`).
  - **X400:** formal selalu TAK-TAHU (SETARA tidak tercapai di 400 baris, F2), dan stimulus baru memakai generator yang sama dengan testbench umpan balik, hanya seed-nya lain.
    - Teks kandidat sama persis dengan referensi (spasi diabaikan): K1 15/17, K4 18/20.
    - Dua sisanya (Prob070, Prob118, di K1 dan K4) **tidak terbantah**, belum terbukti benar.
    - Prob118: `= 0` jadi `<= 0` di cabang reset.
    - Prob070: `assign n710 = (n940 == n512) ? n940 : 1'bx;` disederhanakan jadi `assign n710 = n940;` (lengan `1'bx` adalah *don't care* di referensi). Di K1, kandidatnya juga berbeda dari referensi di baris `n512`.
- **K4 vs K1:** di S 20 vs 20. Di X400 **20 vs 17, selisih 15 poin**: 3 pasangan hanya lolos di K4, 0 pasangan hanya lolos di K1, McNemar eksak p = 0,25.
  - PASS di jawaban pertama: K4 19 vs K1 16.
  - Dengan seed 42 dan temperatur 0, jawaban ulang sering identik walau ada riwayat percobaan yang ditolak (3 kegagalan K1 di bawah). Jadi 5 jawaban kira-kira setara dengan sedikit percobaan berbeda, dan perbandingan jawaban pertama adalah pembanding yang lebih jujur.
- Panjang prompt K1 dan K4 praktis sama (median 17.403 vs 17.401 token per jawaban), sesuai desain.

## Tiga kegagalan K1 di X400

| Pasangan | Yang dilakukan model | Kerucut dari output gagal (`x_tier_cone_stats.py`) |
|---|---|---|
| `Prob080_timer__if_negate__L12` | 5× menambahkan 6 `assign` baru untuk output yang salah (padahal output itu sudah punya penggerak); ditolak guard karena > 5 baris. Bug sebenarnya: kondisi `if` counter di baris 149 | Bug **tidak** langsung menulis output gagal; kerucut 18 potongan (median F1: 3) |
| `Prob099_m2014_q6c__op_swap__L10` | 5× mengedit baris 290, bug di baris 308 | Langsung; kerucut 7 |
| `Prob109_fsm1__logic_invert__L25` | 5× mengedit baris 321, bug di baris 323 | Langsung; kerucut 7 |

Ukuran kerucut ke-20 pasangan, diurutkan (`x_tier_cone_stats.py`): 45, 35, **18**, 15, **7**, 7, **7**, 5, 4, 4, 2, 2, lalu 1 × 8. Tebal = gagal di K1.
- Ketiga kegagalan ada di 7 pasangan dengan kerucut ≥ 7; tidak ada kegagalan di 13 pasangan dengan kerucut ≤ 5.
- Tapi **dua kerucut terbesar (Prob081: 45, Prob091: 35) lolos di K1**. Jadi ini bukan "kerucut terbesar yang gagal".

Model salah lokasi dan mengulang jawaban yang sama walau diberi riwayat percobaan yang ditolak (pola yang sama dengan Prob113 pada 25 Nov siang). Ini pengamatan dari 3 kasus, belum bukti hubungan.

## K0: bug di loop, ditemukan setelah run

Di run pertama, kedelapan kegagalan K0 adalah modul yang gagal compile (mismatch kosong). Penyebabnya di `src/repair_v3.py`:
- Skor awal K0 adalah skor **kode rusak**.
- Modul yang gagal compile skornya lebih buruk, jadi tidak pernah diterima sebagai "modul terbaiknya sendiri".
- Akibatnya model mencoba ulang tanpa pernah melihat pesan error-nya.

Ini **melanggar aturan yang sudah ditulis** ("setelah percobaan pertama: modul terbaiknya sendiri + umpan balik simulator").

Perbaikan: skor awal K0 = paling buruk, jadi kandidat pertama selalu diterima dan error-nya dikirim balik (`tests/test_repair_v3.py::test_k0_sees_its_own_compile_error`). K0 lalu dijalankan ulang di ke-20 pasangan (`results/v3/f1_k0fix/`). Dua angka dilaporkan; yang dipakai adalah 16/20, karena itu yang sesuai aturan. K1 dan K4 tidak terdampak: skor awal kode rusak memang benar untuk keduanya.

Empat kegagalan K0 yang tersisa (`Prob058`, `Prob068`, `Prob115`, `Prob126`) adalah kegagalan model.

## Gerbang H (aturan dari Rencana, dibaca apa adanya)

| Aturan | Hasil | Keputusan menurut aturan |
|---|---|---|
| X400: K4 − K1 ≥ 15 poin → lanjut rencana penuh | **15,0 poin** (20 vs 17) | **Lanjut** |
| S: K0 ≥ K1 → Tier S jadi uji kewarasan | K0 16 < K1 20 | Tidak terpicu |

Yang harus ditulis bersama keputusan ini:

1. **Selisihnya tepat di ambang**, berasal dari 3 pasangan, dan tidak signifikan (p = 0,25, N = 20). K4 sudah di plafon (20/20), jadi selisih sebenarnya bisa lebih besar atau lebih kecil. Ini sinyal arah, bukan bukti.
2. **Tier S kena plafon** untuk K1 dan K4 (20/20). Ini mengonfirmasi D1 di blueprint: di modul pendek, lokalisasi tidak bisa terlihat berguna.
3. **K0 lolos 16/20 di Tier S tanpa melihat kode rusak.** Sebagian besar soal S bisa diselesaikan dari spec saja. Ini mendukung D4 (risiko hafalan HDLBits), walau K1 tetap lebih tinggi.
4. Tier X ini dangkal: bug langsung menulis output yang gagal di 18/20 pasangan (Rencana, "Konteks yang sudah diketahui"). Satu-satunya pasangan yang tidak dangkal (Prob080) termasuk yang gagal di K1.

## Reproduksi

**Jangan jalankan ulang perintah run di `results/v3/f1/` dengan K0.** Baris K0 di sana dibuat oleh loop lama (commit `0219f74`). Loop sekarang sudah diperbaiki, jadi K0 akan memanggil model lagi dan menimpa `summary.csv`.

Replay K1/K4 sudah diuji (25 Nov) di salinan folder: 80/80 baris identik, 0 panggilan model baru. `run_f1.py` tetap mengecek digest model lewat tunnel, jadi replay juga butuh tunnel.

```
# salin dulu ke folder lain kalau hanya ingin memeriksa (run menimpa summary.csv)
python scripts/run_f1.py --pairs-file eval/f1_pairs.txt --out <salinan results/v3/f1> --conditions K1,K4
python scripts/run_f1.py --pairs-file eval/f1_pairs.txt --out <salinan results/v3/f1_k0fix> --tiers S --conditions K0
python scripts/f1_report.py --out results/v3/f1
python scripts/f1_report.py --out results/v3/f1_k0fix
python scripts/x_tier_cone_stats.py
```
