# F5: Pembekuan benchmark (rencana)

Ditulis 26 November 2026. Rencana ini dibuat **sebelum** sampel F6 dipilih dan **sebelum** ada angka apa pun tentang Tier O. Keputusan user di sesi ini: 6 operator satu-baris, K2 dicoret, Tier R dicoba maksimal 4 jam sebagai pekerjaan terakhir.

Agent A beku di `50072b9`. Agent B dan orchestrator beku di `2034914`. Pekerjaan F5 tidak mengubah keduanya.

## 1. Tier O (blueprint §5.3)

- **Operator** ada di `src/inject_o.py`. Registri ini terpisah dari `src/inject.py`, jadi 737 pasangan lama tidak berubah.
  - `var_swap`, `const_off_by_one`, `branch_swap` (ternary), `reset_value`, `bit_index_shift`, `state_target_swap`.
  - Satu mutasi = satu baris, jumlah baris tetap.
- **Tidak dipakai:**
  - `assign_drop`, karena mengubah jumlah baris sehingga fragmen K4 dan "menyentuh baris bug" jadi ambigu.
  - K2 `statis`, karena tidak ada di loop v3 yang sudah beku. Ini masuk paket Lengkap, bukan Inti.
- **Perbaikan sebelum dataset dibangun**, dari uji 5 modul contoh, tanpa angka model atau Agent A:
  - `state_target_swap` tidak menyentuh perbandingan `state==X`.
  - `var_swap` tidak memilih clk, reset, parameter, atau LHS baris itu sendiri sebagai pengganti.
  - Setelah dataset dibangun, operator tidak diubah lagi.
- **Build:** `python tools/build_tier_o.py --clean` → `data/injected_o/` plus `manifest.json` (SHA-256 per berkas).
  - Semua 156 soal dipakai, karena seluruh Tier O adalah data uji.
  - Mutan disimpan kalau kode benar lolos, mutan terkompilasi, dan testbench gagal.
- **Tes:**
  - Setiap kunci jawaban Tier O bisa ditulis sebagai blok EDIT yang lolos guard v2.
  - Prompt Tier O tidak memuat nama atau deskripsi operator, kode benar, atau `bug_line`.

## 2. Tier X150 (heldout)

- Dibangun dari 272 pasangan heldout S (`eval/a3_heldout_x400_build.txt`). Flag-nya sama dengan X400_heldout (`--seed 42`, TB seed 42); yang berbeda hanya `--lines 150`.
- Keluaran: `data/stitched/X150_heldout/`.
- Pasangan yang gagal salah satu dari 4 pemeriksaan dibuang dan dicatat.

## 3. Sampel F6 (ditetapkan sekarang)

### Paket Inti: S, X150, X400 heldout (K1, K3, K4)

- **Kandidat:** pasangan heldout (Prob128–156) yang sah di **ketiga** tier, yaitu irisan `data/injected` heldout ∩ manifest X150_heldout ok ∩ manifest X400_heldout ok.
- **Pemilihan acak** dengan seed **5150**:
  - Kandidat diurutkan menurut nama, diacak, lalu diambil berurutan dengan batas maksimal 2 pasangan per soal, sampai dapat 40.
  - **Tidak ada pelapisan menurut hasil Agent A, operator, atau `bug_line`.** Ini berbeda dari F4. Di sini sampelnya harus mewakili.
- Jumlah pasangan yang gugur di tiap tier dilaporkan.

### Tier O: S dan X400 (K1, K3)

- **Pelapisan hanya menurut operator:** 5 per operator × 6 = 30 pasangan, maksimal 2 per soal, seed **5151**.
- **Untuk tiap operator** (urutan registri):
  - Pasangannya diurutkan menurut nama, lalu diacak.
  - Lalu dicoba satu per satu. Pasangan diambil kalau batas per soal belum penuh dan rakitan X400-nya (`tools/build_tier_x.py`, seed 42, injected = `data/injected_o`) lolos 4 pemeriksaan.
  - Berhenti di 5.
- **Kalau sebuah operator punya kurang dari 5 pasangan sah**, semua yang ada dipakai, dan kekurangannya dicatat. Tidak ada operator yang diganti.
- **Tidak ada evaluasi Agent A pada Tier O sebelum manifest di-commit.**

### Manifest

- `eval/f6_inti_pairs.txt` dan `eval/f6_o_pairs.txt`, dibuat oleh `scripts/select_f6_pairs.py`.
- Manifest X150_heldout, X400_heldout, OX400, dan `data/injected_o` disalin hash-nya ke `eval/f6_benchmark_sha256.json` (folder data rakitan di-gitignore).
- **Semua ini di-commit sebelum run F6 pertama.**

## 4. Perubahan runner (tanpa menyentuh A/B/C)

- `scripts/run_f1.py::load_case` menerima tier baru:
  - `X150_heldout`, `X400_heldout`;
  - `OS` (Tier O pendek, dari `data/injected_o`);
  - `OX400` (Tier O rakitan, `data/stitched/OX400`).
- `tools/build_tier_x.py` mendapat opsi `--injected` (bawaan `data/injected`).
- **Uji regresi:** setelah setiap perubahan, replay offline `k3_dev` dan `f4_ladder` harus identik.

## 5. Daftar beku (dilengkapi)

Mengubah salah satu berkas ini membatalkan angka F6: `src/agent_a_v3.py` + `eval/agent_a_v3_freeze.json`, `src/agent_b_v3.py`, `src/agent_b_fixer.py` (kunci cache, panggilan API), `src/repair_v3.py`, `src/edit_format.py`, `src/agent_c_validator.py`, `src/orchestrator.py`, `src/spec.py` (isi prompt), `src/final_judge.py` (definisi benar).

## 6. Tier R (terakhir, maksimal 4 jam)

- **CirFix** (`github.com/hammad-a/verilog_repair`), diunduh ke folder kosong sendiri dan diperlakukan sebagai data tidak tepercaya.
- **Syarat lanjut:** ≥10 skenario **satu-modul** yang kode benarnya lulus dan kode rusaknya gagal di Icarus.
- **Adaptasi** hanya di `tools/`, karena Agent C sudah beku.
- **RTLLM v2** dipakai hanya kalau memang punya versi rusak buatan pihak lain. Kalau tidak ada, Tier R dicoret dan ditulis.
- Waktu mulai dan selesainya dicatat.
