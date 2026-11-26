# F4: Agent B v3 + tangga eskalasi (rencana)

Ditulis 26 November 2026, **sebelum** run. Pilihan utama disetujui user di sesi ini, yaitu prompt, aturan v2, dan kondisi.

## Status butir F4 (blueprint §4.3, §4.4, §7)

| Butir | Status |
|---|---|
| Format edit + guard v2 | Sudah (25 Nov): 737/737 S dan 47/47 X400 kunci jawaban lolos sebagai edit |
| Jawaban tak ter-parse / di luar wilayah ditolak dengan alasan tercatat | Sudah: `edit_error` per langkah di rekaman `steps` |
| Replay dari cache menghasilkan hasil identik | Dibangun sekarang: mode `--offline` di `run_f1.py` (tanpa panggilan model; jawaban yang tidak ada di cache → `LIMIT`), tes `test_replay_from_cache_gives_identical_record`, dan replay nyata `results/v3/k3_dev` → `results/v3/f4_replay_k3dev` |
| Konteks lokal + paket bukti di prompt | **Tidak dipakai (keputusan user 26 Nov).** Prompt tetap seluruh modul bernomor + log simulator, sama dengan F1 dan K3. Alasannya: semua angka F1/K3 memakai prompt ini, prompt-nya muat (±17.800 token), dan perbandingan K1/K3/K4 hanya berbeda di informasi lokasi. Dicatat sebagai penyimpangan dari blueprint §4.3 butir 2 |
| Tangga eskalasi | v1 sudah ada (K3). v2 diuji di bawah |

## Tangga v2 (`K3v2` di `src/repair_v3.py`)

Tangga v1 (`K3_STAGE_BY_CALLS = (1, 1, 2, 3, 4)`) tetap menjadi dasar, ditambah dua aturan.

**(a) Edit di luar wilayah yang masih di kerucut dibuka.**
- Kalau jawaban ditolak dan hunk-nya menyentuh baris di luar wilayah, hitung baris-baris itu.
- Kalau **semua** baris itu ada di dalam fragmen kandidat (irisan kerucut output gagal menurut Agent A), fragmen-fragmen itu ditambahkan ke wilayah.
- Jawaban yang **sama** diterapkan ulang dengan wilayah baru, tanpa panggilan baru.
- Wilayah tambahan tetap berlaku di jawaban berikutnya sampai ada edit yang diterima. Setelah itu Agent A menghitung ulang, dan wilayah tambahan dibuang.
- Kalau ada satu saja baris yang di luar kerucut, jawaban tetap ditolak seperti v1.
- Fragmen bug selalu ada di kerucut (737/737, 386/386, 238/238 di F3), jadi aturan ini tidak bisa membuka seluruh modul.

**(b) Jawaban mengulang menaikkan sisa jadwal.**
- "Mengulang" artinya hunk ternormalisasi (nomor baris + OLD + NEW, spasi diabaikan) sama persis dengan percobaan yang sudah ditolak, pada kode terbaik yang sama.
- Setiap kali jawaban mengulang, `offset += 1`, dan anak tangga = `min(4, jadwal_v1 + offset)`.
- Contoh: kalau jawaban ke-2 mengulang jawaban ke-1, anak tangganya menjadi 1, 1, **3, 4, 4**, bukan 1, 1, 2, 3, 4.
- Alasan memakai offset: kenaikan yang hanya berlaku untuk satu jawaban berikutnya tidak berefek, karena jawaban ke-3 memang sudah naik di v1.
- Daftar percobaan ditolak dikosongkan setiap ada edit yang diterima.

**Yang sama dengan v1:**
- Anggaran 5 jawaban dan cara hitungnya.
- Prompt dibangun persis seperti K3. Jawaban pertama v1 dan v2 identik, jadi K3v2 memakai cache K3 dan prompt yang sama tidak memanggil DGX dua kali.
- Agent A beku `50072b9` dan bobotnya tidak disentuh.
- K1 dan K4 tidak berubah.

**Asal aturan:** keduanya diusulkan dari 47 pasangan K3 dev.
- (a) dari Prob034 dan Prob074: jawaban pertama mengedit baris bug yang sebenarnya, tapi ditolak.
- (b) dari Prob080, Prob119, dan Prob121: jawaban ke-2 sama dengan jawaban ke-1.

Karena itu keduanya **harus diuji di pasangan baru**.

## Sampel

- `eval/f4_pairs.txt`, dibuat oleh `python scripts/select_f4_pairs.py`, deterministik dengan seed 20261126.
- Isinya 40 pasangan X400 dari `data/stitched/X400_tune` (dev, Prob001–127). Semua lolos 4 pemeriksaan dan belum pernah dipakai untuk repair.
- Dua lapis menurut Top-1 Agent A v3 beku di `eval/agent_a_v3_tune_eval.json`:
  - **meleset** (20 dari 56 kandidat): if_negate 8, op_swap 4, posedge_to_negedge 4, logic_invert 3, cmp_flip 1.
  - **kena** (20 dari 330).
- Maksimal 2 pasangan per soal.
- Lapis ditentukan dengan `bug_line`, hanya untuk **memilih**. `bug_line` tidak pernah masuk prompt.
- Lapis meleset sengaja dibuat berlebih. Di 386 pasangan ini Top-1 Agent A 87% (ini data setelan), jadi sampel acak hanya akan memberi ±5 kasus lokalisasi salah.

## Kondisi dan urutan

- Per pasangan, kondisi dijalankan berurutan **K3 → K3v2 → K1**. Model, digest, seed 42, temperatur 0, thinking mati, dan guard sama dengan F1/K3.
- Hasil disimpan di `results/v3/f4_ladder/`, log di `results/v3_f4_ladder_run.log`.

```
python scripts/run_f1.py --pairs-file eval/f4_pairs.txt --out results/v3/f4_ladder --tiers X400_tune --conditions K3,K3v2,K1
python scripts/f1_report.py --out results/v3/f4_ladder
```

## Yang dilaporkan

Semua angka dilaporkan per lapis dan totalnya. Rate tidak digabung tanpa label lapis.

- Lolos dan benar (hakim akhir F2).
- PASS di jawaban pertama.
- Anak tangga tempat PASS tercapai.
- Jumlah jawaban sampai PASS.
- Berapa kali aturan (a) dan (b) terpicu.
- McNemar eksak K3v2 vs K3 dan K3v2 vs K1. Semuanya eksploratif (dev, N = 40).

## Aturan keputusan (ditetapkan sekarang)

1. **v2 dipakai di F6** kalau pasangan yang **benar** hanya di v2 ≥ 1 dan lebih banyak daripada yang benar hanya di v1.
2. **Kalau seri** (jumlah sumbang sama), v2 dipakai hanya kalau total jawaban yang dipakai di lapis meleset lebih sedikit daripada v1. Kalau tidak, v1 dipertahankan.
3. **Kalau v1 lebih banyak benar-sendiri**, v1 dipertahankan dan v2 dilaporkan sebagai hasil negatif.

Hasil ini hanya menunjukkan arah, bukan bukti (N kecil, dev). Setelah keputusan diambil, **Agent B + orchestrator dibekukan**, dan commit hash-nya dicatat di FACTS sebelum F5/F6.
