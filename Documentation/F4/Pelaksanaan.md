# F4: hasil uji tangga (K3 v1 vs K3v2 vs K1)

Dijalankan 26 November 2026 sesuai `Rencana.md` (aturan di-commit sebelum run, commit `f2e438e`). Selama run tidak ada aturan yang diubah.

## Run

- 40 pasangan X400_tune dev baru (`eval/f4_pairs.txt`): 20 di lapis **meleset** (Top-1 Agent A salah) dan 20 di lapis **kena**.
- Model, digest, seed, guard, anggaran, dan Agent A beku (`50072b9`) sama dengan F1/K3.
- Hasil ada di `results/v3/f4_ladder/`, log di `results/v3_f4_ladder_run.log`, laporan dari `python scripts/f4_report.py --out results/v3/f4_ladder`.
- Tunnel putus sekali di pasangan pertama (13:20). Pasangan itu tercatat `LIMIT api_unavailable`, lalu dilanjutkan dengan `--resume` tanpa mengulang jawaban yang sudah ada.
- Hasil akhirnya 120 baris, 0 LIMIT.

## Hasil (benar = lolos + stimulus baru + bukan BEDA)

| Lapis | Kondisi | Benar | PASS jawaban ke-1 | Jawaban dipakai | Anak tangga PASS (1/2/3/4) |
|---|---|---|---|---|---|
| meleset (20) | K3 v1 | **15** | 2 | 75 | 2 / 5 / 7 / 1 |
| meleset (20) | K3v2 | 13 | 2 | 73 | 3 / 1 / 7 / 2 |
| meleset (20) | K1 | 12 | 9 | 57 | — |
| kena (20) | K3 v1 | **17** | 15 | 35 | 16 / 1 / 0 / 0 |
| kena (20) | K3v2 | 17 | 15 | 35 | 16 / 1 / 0 / 0 |
| kena (20) | K1 | 15 | 14 | 41 | — |

- **Hakim akhir:** 89/89 kandidat yang lolos juga lolos stimulus baru (seed 7001–7003). Formal selalu TAK-TAHU (X400). Tidak ada lolos-palsu.
- **Lapis tidak boleh digabung jadi satu rate.** Lapis meleset sengaja dibuat berlebih (di populasi aslinya 56/386).

## Perbandingan berpasangan (benar)

- **K3v2 vs K3:**
  - meleset 0:2, p = 0,5.
  - kena 0:0.
  - Yang hanya benar di v1: Prob127_lemmings1 `if_negate` dan `posedge_to_negedge`.
- **K3 vs K1:**
  - meleset 5:2, kena 2:0, total 7:2, p = 0,18.
- **K3v2 vs K1:**
  - total 6:3, p = 0,51.

## Keputusan (aturan dari Rencana)

**v1 dipertahankan.** Di metrik benar, v1 punya lebih banyak pasangan yang benar sendiri (0 vs 2), jadi menurut aturan 3, v2 dilaporkan sebagai hasil negatif. F6 memakai `K3` dengan `K3_STAGE_BY_CALLS = (1, 1, 2, 3, 4)`. Kode `K3v2` tetap ada, tapi hanya untuk reproduksi.

## Kenapa v2 kalah (eksploratif, dilihat setelah hasil)

- **Aturan (b) melompati anak tangga 2.**
  - Jawaban ke-2 hampir selalu mengulang jawaban ke-1 di lapis meleset. Aturan (b) terpicu 20 kali di sana, di setiap pasangan yang gagal di anak tangga 1.
  - Karena itu v2 langsung loncat dari fragmen #1 ke kerucut (anak tangga 3).
  - Hasilnya, PASS di anak tangga 2 turun dari 5 ke 1.
  - Di Prob127 `posedge_to_negedge` dan Prob079 `logic_invert` L13, v1 lolos tepat di anak tangga 2 (tiga fragmen teratas). Di v2, wilayah kerucut lebih lebar dan model meleset di sana. Prob127 gagal total, sedangkan Prob079 baru lolos di anak tangga 4.
  - **Penghematan v2 (lebih cepat 1 jawaban di 7 pasangan) dibayar dengan kehilangan 2 pasangan.**
- **Aturan (a) terpicu 4 kali.**
  - Dua kali membantu: Prob080 lolos di jawaban ke-2 (v1 ke-3), Prob095 lolos di ke-3 (v1 ke-4).
  - Satu kali, di Prob074 `op_swap`, fragmen bug (329–331) dibuka, editnya disimulasikan, tapi hasilnya tetap FAIL. Pasangan ini gagal di ketiga kondisi.
  - Satu kali, di Prob127 `if_negate`, fragmen dibuka, tapi editnya tidak mengubah apa-apa. Setelah itu prompt v2 berbeda (wilayah tambahan masuk ke kalimat lokasi), dan alur jawabannya menyimpang dari v1, yang lolos di jawaban ke-3.
  - **Di lapis kena, aturan (a) tidak pernah terpicu.** Aturan (b) terpicu 5 kali tanpa mengubah hasil.
- **Ide yang belum diuji:** "aturan (a) saja, tanpa (b)".
  - Ini **belum boleh dipakai**, karena idenya muncul setelah melihat data ini.
  - Kalau mau diuji, harus di pasangan baru lagi dengan aturan yang ditulis sebelum run.

## Temuan lain

- **Lokalisasi tetap membantu walau Top-1 salah.** Di lapis meleset, K3 15 vs K1 12, karena tangga menyelamatkan pasangan itu.
  - Tapi K1 jauh lebih sering lolos di jawaban pertama (9 vs 2).
  - Jadi biaya lokalisasi yang salah adalah jawaban tambahan, bukan kegagalan.
- **K1 di sampel ini (27/40) jauh di bawah K1 di 47 pasangan F1 (41/47).**
  - Lapis meleset diisi `if_negate` dan FSM (Prob110, 111, 119, 120, 127), yang memang lebih sulit.
  - Kedua sampel ini tidak bisa dibandingkan langsung.

## F4 selesai

| Syarat F4 (blueprint §7) | Bukti |
|---|---|
| 737/737 kunci jawaban lolos sebagai edit guard v2 | `tests/test_edit_format.py` (sejak 25 Nov) |
| Jawaban tak ter-parse / di luar fragmen ditolak dengan alasan tercatat | `edit_error` per langkah di `steps` |
| Replay dari cache identik | `results/v3/f4_replay_k3dev/`: 47/47 rekaman sama, tanpa panggilan model; `test_replay_from_cache_gives_identical_record` |
| Tangga eskalasi | v1 dipilih lewat uji ini |

**Agent B + orchestrator dibekukan** di commit yang memuat dokumen ini. Hash-nya dicatat di FACTS §7. Mulai sekarang, perubahan pada `src/agent_b_v3.py`, `src/repair_v3.py`, `src/edit_format.py`, `src/agent_c_validator.py`, atau `src/orchestrator.py` membatalkan angka F6.

## Keterbatasan

- Data dev, N = 40, dan semua p > 0,05. Hasil ini hanya arah.
- Agent A disetel di 386 pasangan yang sama dengan sumber sampel ini. Di heldout, Top-1 lebih rendah (58,8%), jadi lapis meleset akan lebih besar.
- Pilihan "meleset/kena" memakai `bug_line`, tapi hanya untuk memilih pasangan. `bug_line` tidak pernah masuk prompt.
