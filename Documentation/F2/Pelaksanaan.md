# F2: Agent C v3 (25 November 2026)

Dikerjakan saat DGX tidak bisa dijangkau dari laptop (TCP port 22 timeout, ping gagal, di jaringan yang sama dengan tunnel yang berhasil siang harinya). Tidak ada panggilan model di fase ini.

## Yang dibangun

| Bagian | Berkas | Isi |
|---|---|---|
| Hakim akhir, formal | `src/final_judge.py` (`formal_equiv`) | Yosys 0.66: `proc -norom`, `clk2fflogic`, `miter -equiv -ignore_gold_x`, `sat -tempinduct`, register tanpa `initial` = X. Keluaran SETARA / BEDA / TAK-TAHU |
| Hakim akhir, stimulus baru | `src/final_judge.py` (`fresh_stimulus`) | Testbench diferensial acak dengan seed 7001–7003, yang tidak dipakai selama perbaikan |
| Keputusan | `judge()` | **benar** = lolos + stimulus baru PASS + formal bukan BEDA |
| Paket bukti | `src/evidence.py` | Output yang salah, jumlah mismatch, waktu pertama, dan tabel ≤8 sampel di sekitar mismatch pertama (input, harapan, sebenarnya). Nilai dibaca sebelum tepi clock. **Belum dipakai di prompt F1** |
| Skor bergradasi | `src/agent_c_validator.py` (`graded_score`) | −2 tanpa kandidat, −1 gagal compile, selain itu 1 − mismatch/sampel. Hanya metrik; rollback tetap memakai `score_result` |

Sinyal internal DUT (blueprint §4.1 butir 2) belum dicoba.

## Tiga masalah Yosys yang ditemukan dan diperbaiki

| Masalah | Dampak sebelum diperbaiki | Perbaikan |
|---|---|---|
| `-set-init-zero` mengabaikan nilai `initial` | Mutasi `initial_value` (Prob104) dinilai SETARA | Register mulai dari X (`-set-init-undef -enable_undef`), dan X di referensi cocok dengan apa pun |
| Yosys menolak `always_comb` yang membentuk latch | 82 kode rusak dan 7 referensi jadi TAK-TAHU (ERROR) | `always_comb` → `always @*`, hanya untuk Yosys |
| `case` diubah menjadi ROM (`$meminit`) yang tidak punya model SAT | 72 kode rusak dan 9 referensi jadi TAK-TAHU | `proc -norom` |

Tanpa `clk2fflogic`, mutasi `posedge_to_negedge` dinilai setara, karena model SAT memperlakukan semua flip-flop sebagai satu langkah clock.

## Syarat selesai F2

`python scripts/f2_judge_selfcheck.py` → `results/f2_judge_selfcheck.json`; `python scripts/f2_evidence_check.py` → `results/f2_evidence_check.json`.

| Syarat | Hasil | |
|---|---|---|
| Paket bukti sah untuk 737 pasangan | **737/737**. Tidak ada nama sinyal internal referensi di bukti | ✅ |
| Referensi vs referensi: 0 BEDA (156 soal) | **142 SETARA, 14 TAK-TAHU, 0 BEDA**. Stimulus baru 156/156 PASS | ✅ |
| Kode rusak tidak ada yang SETARA (737) | **704 BEDA, 28 TAK-TAHU, 5 SETARA**. Kelima SETARA diperiksa satu per satu (di bawah) | ✅ dengan catatan |
| Tier X400 (47) | Referensi vs referensi: 47 TAK-TAHU, 0 BEDA. Kode rusak: **42 BEDA**, 5 TAK-TAHU (4 timeout 300 s, 1 ERROR reset asinkron). Maks 370 s per pemeriksaan | ✅ |

Kelima kode rusak yang dinilai SETARA:

| Pasangan | Sebab | Jenis |
|---|---|---|
| `Prob078`, `Prob097`, `Prob106`, `Prob114` (`sens_drop`) | Sensitivity list yang tidak lengkap diabaikan saat sintesis, sedangkan simulator mematuhinya | Titik buta formal yang sudah dikenal |
| `Prob125_kmap3__case_value__L16` | Mutasi membuat input 5 menghasilkan `1'bx`. Yosys memperlakukan `x` di kandidat sebagai *don't care*, sedangkan testbench memperlakukan X di DUT sebagai salah | Titik buta formal |

Ini bukan bug di alat. Hakimnya tetap aman, karena "benar" juga mensyaratkan lolos testbench dan stimulus baru. Dua titik buta ini harus ditulis di keterbatasan.

Penyebab 28 TAK-TAHU: 19 tanpa contoh dalam 24 langkah tapi induksi belum terbukti, 6 ERROR reset asinkron dengan nilai tidak konstan (Yosys `proc`), 3 timeout.

## Catatan untuk Tier X

SETARA praktis tidak tercapai di modul 400 baris: referensi vs referensi selalu TAK-TAHU. Jadi di Tier X, lapis formal hanya berfungsi sebagai pendeteksi BEDA. Keputusan "benar" di sana bertumpu pada stimulus baru + tidak BEDA. Jumlah TAK-TAHU dilaporkan.

## Test

1844 lulus (`python -m pytest tests -q`), termasuk `tests/test_final_judge.py`: 7 jenis soal (kombinasional, tepi clock, reset asinkron, nilai initial, FSM, latch, case→ROM), kode lain yang setara, stimulus baru, tabel bukti, dan skor bergradasi.
