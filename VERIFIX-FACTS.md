# VeriFix — Fakta Proyek (Sumber Kebenaran)

> **Dokumen ini adalah acuan utama.** Kalau ada dokumen lain yang bertentangan
> dengan isi file ini, file ini yang benar.
> Terakhir diverifikasi: **6 November 2026** (GATE 2, lihat §6c; sebelumnya 5 Nov §6b,
> 2 Nov §6). Semua angka di sini dijalankan ulang, bukan dikutip dari laporan lama.
>
> Dokumen historis yang **tidak berlaku lagi** untuk scope:
> `(Original)VeriFix-Project-Details.md`, `NotebookLMRangkumPaper.md`
> (bagian "relevansi"-nya masih membahas Llama/LoRA/Docker).

---

## 1. VeriFix dalam 1 kalimat

VeriFix adalah program yang menerima modul Verilog yang salah, **menunjuk
baris yang kemungkinan salah** (Agent A), **meminta AI memperbaiki baris itu
saja** (Agent B), lalu **membuktikan perbaikannya benar dengan simulasi
testbench** (Agent C). Langkah B dan C diulang sampai lolos atau batas habis.

## 2. VeriFix dalam 1 paragraf

LLM sudah lumayan jago *menulis* Verilog baru, tapi sering ngawur kalau
disuruh *memperbaiki* kode yang sudah ada. Patch-nya kebesaran, merusak
bagian lain, atau kelihatan benar padahal salah fungsi. Penelitian
(HDL-FixBench, 2025) menunjukkan bahwa perbaikan yang berhasil biasanya
**kecil dan terarah**. VeriFix menguji ide itu: **cari dulu lokasinya,
baru perbaiki sedikit, lalu verifikasi dengan simulator.** AI tidak pernah
dipercaya begitu saja. Yang memutuskan benar/salah adalah simulator
(Icarus Verilog) dan testbench yang dikunci dengan hash, supaya AI tidak
bisa "curang".

---

## 3. Scope: dulu vs sekarang

Proposal awal terlalu besar untuk waktu 11 minggu, jadi dipangkas pada 5 Okt 2026.

| Aspek | Proposal awal (TIDAK BERLAKU) | **Sekarang (BERLAKU)** | Alasan |
|---|---|---|---|
| Model AI | Llama 3.1 8B + fine-tune LoRA | **Model gratis `opencode/big-pickle`** lewat `opencode run` | Fine-tune butuh 1–2 bulan + GPU. Paper HWFixBench: model Verilog hasil fine-tune bisa lebih buruk dari base model |
| Simulator | Verilator | **Icarus Verilog 13.0** (via MSYS2) | Sudah terpasang, cukup untuk modul kecil |
| Lingkungan | Docker | **Langsung di Windows** | Tidak perlu Docker/WSL |
| Benchmark | HDL-FixBench (OpenTitan, CVA6) | **VerilogEval v2** (156 soal) + bug buatan sendiri | HDL-FixBench butuh Docker, dan Icarus tidak bisa compile proyek sebesar itu |
| Agent A | Rule-based + LLM | **Rule-based saja (regex), tanpa AI** | Gratis, cepat, deterministik |
| Durasi | 9 bulan | **11 minggu** (mulai 5 Okt 2026) | Sisa waktu nyata |

**Yang tidak berubah:** 3 agent (Cari → Perbaiki → Cek), loop berulang, dan
prinsip "AI memperbaiki kode yang ada, bukan menulis dari nol".

---

## 4. Cara kerja pipeline

```
 Dataset bug  ──►  ORCHESTRATOR  (src/orchestrator.py)
 (data/injected)        │  cek hash testbench SEBELUM & SESUDAH (anti-curang)
                        ▼
                 ┌─ Agent A  Localizer ─► "baris 8 paling mencurigakan"
                 │
   maks 5x/ronde ├─ Agent B  Fixer (AI) ─► kode baru, HANYA baris curiga yang boleh berubah
                 │
                 └─ Agent C  Validator ─► PASS / FAIL + jumlah mismatch + petunjuk singkat
                        │
                        ├─ PASS  → selesai
                        ├─ FAIL tapi lebih baik → simpan sebagai kandidat terbaik
                        └─ FAIL lebih buruk     → ROLLBACK ke kandidat terbaik
```

| Komponen | Input | Output | File |
|---|---|---|---|
| **Mesin suntik bug** | Jawaban benar `_ref.sv` | Versi rusak + nomor baris bug (kunci jawaban) | `src/inject.py`, `tools/build_dataset.py` |
| **Agent A — Localizer** | Kode rusak | Daftar ≤10 baris curiga, urut dari skor tertinggi | `src/agent_a_localizer.py` |
| **Agent B — Fixer** | Kode rusak + baris curiga + spesifikasi + feedback C | Kode hasil perbaikan (ditolak kalau mengubah baris di luar daftar) | `src/agent_b_fixer.py` |
| **Agent C — Validator** | Kode kandidat + testbench | PASS/FAIL, jumlah mismatch, waktu mismatch pertama | `src/agent_c_validator.py` |
| **Orchestrator** | Satu pasangan bug | Status akhir: `PASS` / `FAIL` / `LIMIT` / `TAMPERED` | `src/orchestrator.py` |
| **Kunci testbench** | 156 testbench | Hash SHA-256; berubah → `TAMPERED` | `tools/tb_guard.py` |

Batas keras per pasangan: **5 iterasi per ronde (maks 2 ronde), total 900 detik, total 15
panggilan AI.** Satu panggilan AI maks 300 detik.

**Eskalasi (sejak 6 Nov):** kalau ronde 1 (top-10 Agent A) gagal semua, ronde 2 memakai
**semua baris kode** sebagai baris curiga. Aturan Agent A tidak berubah. Ronde tempat
PASS tercapai dicatat di `pass_round`; **hanya `pass_round = 1` yang murni hasil top-10 Agent A.**

### Contoh nyata (Prob012, gerbang XNOR)

| Tahap | Isi |
|---|---|
| Kode benar | `assign out = ~(a^b);` |
| Bug disuntik (operator `logic_invert`, baris 8) | `assign out = ~(~(a^b));` → hasilnya XOR, bukan XNOR |
| Agent C baseline | FAIL, **219 mismatch dari 219 sampel** |
| Agent A | Baris 8 di peringkat 1 (aturan `NEG_RHS`: assign dengan `~`) |
| Agent B (AI) | Mengembalikan `assign out = ~(a^b);`, hanya baris 8 yang berubah |
| Agent C | **PASS**, 0 mismatch |

Reproduksi tanpa AI (replay cache): salin `results/verify_2026-11-05_guard` ke folder
sementara, lalu `python scripts/run_pipeline.py --out <folder> --work <folder>/orch --pair Prob012_xnorgate__logic_invert__L8`
→ PASS, 0 panggilan AI. (Disalin dulu karena run menimpa `orch_*.json` dan
`batch_summary.csv` di folder `--out`.)

---

## 5. Angka yang sudah diverifikasi (terakhir 6 Nov 2026)

| Hal | Nilai | Cara cek |
|---|---|---|
| Soal VerilogEval di dataset asli | 156 | `Dataset/patched/*_test.sv` |
| Pasangan bug di `data/injected/` | **737 pasangan, 156/156 soal** (dibangun ulang 2 Nov) | `ls data/injected \| wc -l` |
| Operator mutasi yang menghasilkan bug | 11 dari 12 (`blocking_to_nonblocking` = 0) | `ls data/injected` dikelompokkan per operator |
| **Agent A — angka resmi** (heldout Prob128–156, N=272) | **Top-1 48,9% / Top-3 71,7% / MRR 0,620** | `python eval/localizer_eval.py` (bagian "per split") |
| Agent A pada split dev (Prob001–127, dipakai menyusun aturan) | 68,8% / 91,2% / 0,807 — **jangan dikutip sebagai akurasi** | idem |
| Agent A semua 737 (dev + heldout campur) | 61,5% / 84,0% / 0,738 | idem |
| Tebak acak (heldout) | Top-1 5,8% / Top-3 16,6% | idem |
| Agent A tanpa aturan khusus-operator (heldout) | Top-1 9,6% / Top-3 29,8% | idem |
| Agent A operator terlemah (heldout) | `cmp_flip` 0/59, `op_swap` 0/25 di Top-1 | idem |
| Agent C — PASS palsu aturan lama / baru | 221/737 (30%) → **0/737** | `python scripts/audit_validator.py` |
| Test otomatis | **844 lulus** (6 Nov) | `python -m pytest tests -q` |
| Kunci anti-curang | 312 berkas: 156 testbench + 156 referensi (5 Nov) | `python tools/tb_guard.py verify` |
| Pipeline end-to-end (spec asli + Agent C baru) | **13/13 PASS** (3 pasangan Minggu 6 + 10 acak seed 42) — **sampel kecil** | `results/e2e_specfix/`, `results/leak_ablation/` |
| Efek bocoran spec (10 pasangan) | bocor 10/10 vs asli 10/10 — tidak ada beda di sampel ini | `python scripts/leak_ablation.py` |
| Pipeline setelah audit 5 Nov + guard diperketat | **6/6 PASS** di iterasi 1, semua patch 1 baris (3 pasangan Minggu 6 + 3 heldout yang sulit bagi Agent A) — **sampel kecil, dipilih, bukan tingkat keberhasilan** | `results/verify_2026-11-05_guard/` |
| **GATE 2 (split dev, 30 pasangan, 30 soal)** | **LULUS, G1–G5.** 29/30 PASS (selang 95%: 83,3–99,4%), 28 di iterasi 1, 36 panggilan AI, median 22,6 s/pasangan. **Optimistis, jangan dikutip sebagai akurasi VeriFix** | `python eval/gate2_report.py --out results/gate2 --manifest eval/gate2_pairs.txt --replay results/gate2_replay2` |
| Mutu patch GATE 2 | 29/29 menyentuh baris bug, 28/29 satu baris, 24/29 sama persis dengan kunci jawaban (5 sisanya diperiksa manual: setara) | idem |
| Run stres (4 pasangan dev, baris bug di luar jangkauan, setelan khusus 2 iterasi/ronde) | **0/4 PASS di ronde 1, 4/4 di ronde 2**, 4/4 menyentuh baris bug. Menguji jalur eskalasi, **bukan tingkat keberhasilan** | `results/gate2_stress_v2/` |

> **Kenapa angkanya beda dengan laporan Minggu 1–6?**
> - Laporan menyebut Top-1 33,3%. Itu hasil awal (N=30) **sebelum** aturan
>   Agent A diperbaiki. Angka resmi sekarang 48,9% (heldout, N=272).
> - Laporan menyebut 737 pasangan, dan angka itu benar lagi. Sempat hanya 460 pasangan
>   (Prob001–Prob127) karena file Prob128–Prob156 tidak ikut ter-commit pada 12 Okt, lalu
>   dibangun ulang dengan `python tools/build_dataset.py --clean`.
> - **Jangan mengutip angka dev atau "semua 737"** (68,9% / 89,8%, 68,8% / 91,2%,
>   61,5% / 82,9%, 61,5% / 84,0%). Angka-angka itu memuat soal yang dipakai untuk
>   menyusun aturan Agent A. Yang dikutip: **48,9% / 71,7% / 0,620**.
> - Top-3 dev/semua naik sedikit pada 5 Nov karena satu baris tidak lagi memakan
>   beberapa slot top-10 (§6b). Angka heldout **tidak berubah**.

---

## 6. Audit validitas (2 Nov 2026): tiga masalah, semuanya sudah diperbaiki

Detail lengkap, bukti, dan angka: `Documentation/Perbaikan Validitas/Pelaksanaan.md`.

| # | Masalah | Perbaikan | Pengaman |
|---|---|---|---|
| 1 | Agent B menerima **deskripsi bug** ("kondisi if dibalik") sebagai spesifikasi = kunci jawaban | `src/spec.py` → spec asli `Dataset/Verilog-eval/<problem>_prompt.txt`, tanpa fallback | `tests/test_spec_no_leak.py` (741 test) |
| 2 | Aturan Agent A disetel **dan** diuji pada soal yang sama (Prob001–127) | Split dev/heldout, baseline acak, varian tanpa aturan khusus; aturan dibekukan | `eval/localizer_eval.py` |
| 3 | Agent C memberi **PASS palsu** pada modul multi-output (membaca "no mismatches" milik satu output), dan default ke PASS kalau tidak ada ringkasan | PASS hanya jika `Mismatches: 0 in N samples` | `tests/test_validator_verdict.py` |

Yang masih harus diakui:
- Agent A sudah diuji pada **soal** baru, tetapi **jenis bug**-nya tetap 12 operator
  yang sama. Tanpa aturan khusus-operator, Agent A hampir setara tebak acak, jadi
  Agent A adalah *detektor pola bug yang sudah dikenal*.
- Dokumen lama menyebut Agent A memakai AST `pyverilog`. Kode sebenarnya memakai
  **regex + pelacakan blok `begin/end`**, tanpa pyverilog.

## 6b. Audit pra-GATE 2 (5 Nov 2026)

Detail: `Documentation/Audit Pra-GATE 2/Pelaksanaan.md`.

| # | Masalah | Perbaikan |
|---|---|---|
| 1 | **Loop perbaikan tidak berguna**: setelah rollback, prompt iterasi berikutnya identik, jadi replay cache mengulang jawaban gagal (1 panggilan AI dalam 3 iterasi) | Percobaan yang ditolak diringkas dan dikirim ke Agent B (`history`) |
| 2 | `scripts/compare_backends.py` masih mengirim deskripsi bug sebagai spec | `load_spec`, plus test statis untuk semua skrip |
| 3 | Agent C: timeout simulasi bikin batch crash, artefak run lama terbaca, feedback minim | Timeout jadi `FAIL`, artefak lama dihapus, feedback memuat petunjuk per output + pesan compile error |
| 4 | Orchestrator: `ref_path=None` jadi `"None"`, PASS tanpa cek hash akhir, baris curiga tidak direkam | Diperbaiki |
| 5 | `tb_guard` tidak mengunci `_ref.sv` | Mengunci 156 testbench + 156 referensi |
| 6 | Top-10 Agent A berisi baris duplikat (514/737 pasangan) | Satu entri per baris; aturan/skor tidak diubah; heldout tetap 48,9/71,7/0,620 |
| 7 | 13 skrip `write_agent_a*.py` bisa menimpa Agent A yang sudah dibekukan | Dihapus beserta 12 skrip coretan; unit test dipindah ke `tests/` |
| 8 | Line guard bisa diakali (Prob144: AI menjejalkan statement benar ke baris curiga untuk menetralkan baris bug di luar daftar) | Guard diperketat: tolak baris kode yang disisipkan atau dihapus, dan baris yang mendapat statement/kata kunci tambahan. Kunci jawaban 737/737 tetap lolos |

## 6c. GATE 2 (6 Nov 2026)

Detail: `Documentation/Week 7/Pelaksanaan.md`.

| # | Masalah yang ditemukan | Perbaikan |
|---|---|---|
| 1 | Timeout 300 s tidak keras: tercatat sampai 524,8 s, karena `node` di bawah `cmd /c` tidak ikut mati. Batch bisa menggantung | Seluruh pohon proses dimatikan (`run_with_hard_timeout`) |
| 2 | Retry di dalam `fix()` tidak terhitung, sehingga batas 15 panggilan tidak keras | Dihitung dari `attempts`, retry dibatasi sisa kuota |
| 3 | **Line guard diakali lagi** (Prob069): ternary `1'b1 ? ... :` membuat baris bug jadi kode mati, simulator tetap lulus | Satu baris maks **+3 token**. Kunci jawaban maks +2, trik +5/+13/+176. 737/737 tetap lolos |
| 4 | 3 timeout berturut-turut dianggap layanan mati, sehingga batch berhenti padahal layanan hidup | Hanya gangguan selain timeout yang dihitung sebagai layanan mati |

---

## 7. Status fase & sisa jalan

"Minggu" di dokumen lama = **fase kerja**, bukan minggu kalender. Fase 1–6
dikerjakan 5–12 Okt 2026.

| Fase | Isi | Status |
|---|---|---|
| 1 | Install Icarus, patch testbench, GATE 1 | ✅ Selesai |
| 2 | Mesin suntik bug | ✅ Selesai (dataset 737 pasangan sudah dibangun ulang 2 Nov) |
| 3 | Agent A | ✅ Selesai, aturan dibekukan 2 Nov |
| 4 | Agent C | ✅ Selesai (bug PASS palsu diperbaiki 2 Nov) |
| 5 | Agent B + kunci testbench | ✅ Selesai (bocoran spec diperbaiki 2 Nov) |
| 6 | Orchestrator + rollback + batas keras | ✅ Selesai |
| — | Beres-beres: rebuild dataset, audit & perbaikan validitas | ✅ Selesai 2 Nov |
| — | Audit pra-GATE 2: loop/cache, Agent C, tb_guard, skrip | ✅ Selesai 5 Nov |
| 7 | **GATE 2:** pipeline jalan otomatis di 30 pasangan + eskalasi | ✅ **LULUS 6 Nov** |
| 8 | Eksperimen utama: 40 pasangan **dengan** Agent A (dari heldout) | ⬜ **Berikutnya** |
| 9 | Eksperimen pembanding: 40 pasangan **tanpa** Agent A | ⬜ (mode "tanpa A" belum ada di kode) |
| 10–11 | Laporan + latihan demo | ⬜ |

Perkiraan selesai: ±20 Des 2026 (11 minggu sejak 5 Okt). **Konfirmasi tanggal
pastinya ke dosen pembimbing.**

**Inti risetnya ada di fase 8 vs 9.** Pertanyaannya: *"Apakah menunjuk
lokasi bug dulu (Agent A) membuat AI lebih sering berhasil memperbaiki?"*
Tanpa perbandingan ini, VeriFix cuma demo, belum jadi riset. Metrik utama: **PASS di
ronde 1** dan **PASS yang menyentuh baris bug**. Syarat lainnya ada di
`Documentation/Week 7/Pelaksanaan.md` §6.

---

## 8. Target angka (realistis)

| Ukuran | Target | Pembanding |
|---|---|---|
| Lokalisasi Top-3 | 55–70% | **71,7%** (heldout) ✅ |
| Bug berhasil diperbaiki | 30–50% | HDL-FixBench: model terbaik dunia 40,3% (bug nyata, jauh lebih sulit). GATE 2 29/30 di split dev, **belum angka resmi**; tunggu fase 8 |
| Testbench tidak pernah diubah AI | 100% | Dijamin `tb_guard` |
| Waktu per perbaikan | < 1 menit | GATE 2: median 22,6 s, 23/30 di bawah 60 s, maks 1091,8 s. Satu panggilan AI bisa sampai batas 300 s |

---

## 9. Keterbatasan (jujur)

1. Bug-nya **sintetis** (hasil mutasi otomatis, 12 jenis), bukan bug buatan manusia.
   Agent A belum diuji pada jenis bug di luar 12 operator itu.
2. Modul-modulnya kecil (soal latihan VerilogEval), bukan chip nyata.
3. Model gratis via CLI: `temperature=0` tidak bisa dipaksakan, sehingga
   hasilnya bisa beda tiap dijalankan. Diredam dengan replay cache.
4. Token tidak tercatat (backend CLI tidak mengembalikan usage).
5. Feedback Agent C sebatas petunjuk testbench per output (output mana yang salah,
   berapa kali, kapan pertama), tanpa nilai sinyal. (Sebelum 5 Nov hanya
   "mismatch detected at time #5".)
6. Testbench tertentu tidak bisa melihat bug timing (contoh: Prob053).
7. Eskalasi (sejak 6 Nov) hanya memperlebar daftar ke semua baris kode, karena Agent A
   deterministik dan aturannya dibekukan. Dengan batas 900 s, pasangan yang baris bug-nya
   di luar daftar bisa kehabisan waktu sebelum ronde 2.
8. Eksperimen pemilihan model (3 model × 10 soal) belum dilakukan.
   Model yang dipakai sekarang `big-pickle` karena tersedia dan gratis.
9. Line guard (5–6 Nov) hanya mengizinkan perubahan token di dalam baris curiga,
   maks +3 token per baris. Ini cocok untuk bug mutasi satu token di dataset, tapi
   akan terlalu ketat untuk bug nyata yang perbaikannya butuh statement baru. Guard
   berbasis sintaks juga tidak bisa menutup semua trik penetralan, jadi analisis
   tetap memeriksa apakah patch menyentuh baris bug.
10. Timeout model sering muncul saat baris bug tidak ada di daftar curiga (sampel kecil,
    penyebabnya masih dugaan). Latensi model juga berubah-ubah antar-run.

---

## 10. Glosarium singkat

| Istilah | Arti sederhana |
|---|---|
| **Testbench** | Kode "penguji": memberi input ke modul, membandingkan output-nya dengan jawaban benar |
| **Mismatch** | Satu momen di mana output modul ≠ output jawaban benar. 0 mismatch = lolos |
| **Mutasi / operator** | Cara sistematis merusak kode, misalnya `logic_invert` menambah `~` dan `if_negate` membalik kondisi `if` |
| **Pasangan bug** | Satu file berisi: kode rusak + kode benar + nomor baris bug (kunci jawaban) |
| **Top-1 / Top-3** | % kasus di mana baris bug yang sebenarnya ada di peringkat 1 / 3 besar tebakan Agent A |
| **MRR** | Rata-rata dari 1/peringkat. Peringkat 1 → 1,0; peringkat 2 → 0,5; peringkat 4 → 0,25. Makin dekat 1, makin bagus |
| **Line guard** | Penjaga di Agent B: jawaban AI ditolak kalau mengubah baris di luar daftar curiga, menyisipkan/menghapus baris kode, menambah statement di satu baris, atau menambah lebih dari 3 token di satu baris |
| **Eskalasi** | Kalau semua iterasi ronde 1 gagal, ronde 2 boleh mengubah semua baris kode |
| **Replay cache** | Jawaban AI disimpan di `<folder --out>/fix_*.json`; prompt yang sama tidak memanggil AI lagi. Percobaan yang ditolak ikut masuk prompt berikutnya, jadi jawaban gagal tidak diputar ulang |
| **Rollback** | Kalau perbaikan baru lebih buruk, kembali ke versi terbaik sebelumnya |
| **tb_guard / hash** | "Sidik jari" testbench; kalau berubah, berarti ada yang curang → `TAMPERED` |
| **VCD** | Rekaman nilai semua sinyal sepanjang simulasi |
| **GATE** | Titik cek "lanjut/tidak" dalam rencana |
| **In-distribution** | Diuji pada jenis data yang sama dengan yang dipakai merancang sistem |
| **Ablation / eksperimen pembanding** | Mematikan satu komponen (Agent A) untuk membuktikan komponen itu berguna |
