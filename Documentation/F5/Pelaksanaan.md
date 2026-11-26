# F5: Pembekuan benchmark (hasil)

Dikerjakan 26 November 2026 sesuai `Rencana.md` (commit `cd05341`, ditulis sebelum sampel dan angka).

- **Agent A** (`50072b9`) dan **Agent B + orchestrator** (`2034914`) tidak diubah.
- **Tidak ada panggilan model** dan **tidak ada evaluasi Agent A** pada Tier O atau Tier R selama F5.

## Tier O

- **950 pasangan sah** dari 156 soal (`data/injected_o/`, `manifest.json`).
  - Per operator: var_swap 316, const_off_by_one 246, state_target_swap 174, branch_swap 131, bit_index_shift 45, reset_value 38.
  - Dibuang: 20 karena gagal compile, 15 karena lolos testbench (bukan bug).
- **Operator tidak diubah setelah dataset dibangun.** Dua perbaikan dilakukan sebelumnya, dari uji 5 modul contoh: `state_target_swap` tidak menyentuh perbandingan, dan `var_swap` tidak memilih clk/reset/LHS sebagai pengganti.
- **Tes:**
  - Semua 950 kunci jawaban + 30 OX400 bisa ditulis sebagai satu blok EDIT di dalam fragmen orakel yang lolos guard v2.
  - Prompt Tier O tidak memuat operator, deskripsi, detail, kode benar, atau nama soal.
- **Temuan saat tes kebocoran:**
  - 4 soal "debug" VerilogEval (Prob062, Prob123, Prob131, Prob132) menaruh kode di spec-nya, jadi baris benar bisa terlihat di prompt Tier S. Ini juga berlaku untuk 9 pasangan S lama (3 heldout).
  - Soal-soal ini tidak bisa dirakit ke tier X, jadi **tidak pernah masuk sampel F6**, dan ini dijaga oleh tes.
  - Untuk angka Tier S lama, ini menjadi catatan keterbatasan.

## Tier X150 heldout

- **239/272 sah** (`data/stitched/X150_heldout/`, flag sama dengan X400_heldout).
- Gugur: 30 karena bug tidak memicu mismatch atau ada output lain yang ikut salah, dan 3 karena spec tidak standar.

## Sampel F6 (beku, `cea96fc`)

| Paket | Berkas | Isi |
|---|---|---|
| Inti (K1, K3, K4 × S, X150, X400) | `eval/f6_inti_pairs.txt` | 40 pasangan heldout acak (seed 5150) dari 230 yang sah di ketiga tier. 22 soal (18 soal 2 pasangan, 4 soal 1 pasangan). Operator: if_negate 12, cmp_flip 10, logic_invert 6, case_value 5, posedge_to_negedge 4, sisanya 1 |
| Tier O (K1, K3 × OS, OX400) | `eval/f6_o_pairs.txt` | 30 pasangan, 5 per operator (seed 5151), dari 25 soal (14 pasangan dari soal heldout). 5 kandidat gugur di rakitan OX400 dan diganti menurut aturan |
| Tier R (K1, K3) | `eval/f6_r_pairs.txt` | 16 skenario CirFix, semuanya (tanpa sampling) |

- Hash SHA-256 setiap berkas sampel ada di `eval/f6_benchmark_sha256.json`. `select_f6_pairs.py` memeriksa bahwa berkas rakitan di disk sama dengan manifest.
- `.gitattributes` menjaga `data/injected*` tetap LF, supaya hash tidak berubah saat checkout.

## Tier R (CirFix): **layak, 16/21 skenario**

- Batas 4 jam. Pekerjaan dimulai 18:27 dan selesai di bawah 1 jam.
- **Sumber:** `github.com/hammad-a/verilog_repair`, branch `iverilog`, lisensi MIT.
  - Repo diekstrak ke folder scratch dan tidak ada skrip dari repo yang dijalankan.
  - Checkout biasa gagal di Windows karena nama berkas log mengandung `:`, jadi berkas diambil dengan `git show`.
- **Skenario:** berkas buatan tiga ahli (`*_wadden_*`, `*_kgoliya_*`, `*_ssscrazy_*`) dari 7 proyek satu-modul, total 21.
- **Hasil 4 pemeriksaan** (`tools/tier_r_cirfix.py`, `data/tier_r/manifest.json`):
  - **Lolos 16:** decoder 2, first_counter 3, flip_flop 2, fsm_full 3, lshift_reg 3, mux_4_1 3.
  - **Gugur 5:**
    - sdram_controller 3: lebar berparameter dan port `inout`, tidak didukung pipeline satu-`TopModule`.
    - decoder kgoliya1: kode rusak tidak bisa dikompilasi. Penulis CirFix menulis "Not usable for our experiments".
    - fsm_full wadden2: stimulus acak tidak memicu bug, padahal testbench asli CirFix membedakannya.
- **Testbench asli CirFix** di Icarus membedakan kode benar dan rusak di 15/16 skenario yang lolos. Pengecualiannya fsm_full ssscrazy1: testbench asli tidak membedakan, tapi testbench diferensial kita membedakan.
- **Adaptasi mekanis** (sama untuk kode benar dan rusak, hanya di `tools/`):
  1. Header non-ANSI diubah ke ANSI. Di fsm_full, `clock` diganti jadi `clk`.
  2. **Catatan penanam bug dibuang**, yaitu komentar yang hanya ada di kode rusak. Contoh: fsm_full ssscrazy2 baris 1 berisi "This change is category 1. It represents the errors a student might make".
  3. Spec = kalimat netral + daftar port. CirFix tidak punya spec bahasa alami, dan penulis VeriFix sudah melihat perbaikannya, jadi spec tidak ditulis tangan.
- **Sifat benchmark yang dilaporkan, bukan disaring:**
  - Hanya 12/16 kunci jawaban yang muat dalam ≤5 baris berubah, batas satu percobaan guard v2. Empat lainnya (decoder wadden2 9 baris, tff wadden1/2 masing-masing 6 baris, fsm ssscrazy2 16 baris) hanya bisa diperbaiki bertahap atau dengan perbaikan setara yang lebih kecil.
  - **Titik buta hakim:** di `first_counter_overflow_wadden_buggy2`, kode rusak lolos stimulus baru (seed 7001–7003) dan formal TAK-TAHU, jadi hakim tidak bisa membedakannya dari kode benar. Skenario ini ditandai `judge_blind` di `eval/f6_r_pairs.txt`.
  - Di 15 skenario lain, hakim membedakan kode rusak (13 BEDA formal, sisanya lewat stimulus baru), dan kode benar vs dirinya sendiri dinilai benar 16/16 (formal 13 SETARA, 3 TAK-TAHU di fsm_full).
  - Modulnya pendek (16–102 baris), jadi **Tier R tidak menguji panjang.** Yang diuji adalah jenis bug buatan pihak lain.

## Perubahan runner dan uji regresi

- `run_f1.py::load_case` mendapat tier `X150_heldout`, `X400_heldout`, `OS`, `OX400`, `R`. `f1_report.py::judge_row` mendapat `OS` dan `R`. `build_tier_x.py` mendapat `--injected`.
- **Replay offline `k3_dev` (47) dan `f4_ladder` (120) identik** setelah setiap perubahan, tanpa panggilan model.
  - Satu-satunya beda adalah field `expanded`/`repeat` (F4) yang tidak ada di rekaman lama.

## Yang dicoret di F5 (dan alasannya)

- **K2 `statis`:** tidak ada di loop yang beku (keputusan user).
- **`assign_drop`:** mengubah jumlah baris (keputusan user).
- **Tier R sdram_controller:** tidak didukung pipeline.
