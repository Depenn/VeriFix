# VeriFix — Fakta Proyek (Sumber Kebenaran)

> **Dokumen ini adalah acuan utama.** Kalau ada dokumen lain yang bertentangan
> dengan isi file ini, file ini yang benar.
> Terakhir diperbarui: **6 Desember 2026** (uji ketahanan hakim F6 selesai, §7 F6 + F7; perapihan dokumen: label v1/v3 di §3–§10, peta dokumen di `AGENTS.md`, Laporan Minggu 1–6 dihapus; DGX jadi mesin komputasi §6d; F6 selesai, hasil utama §7 F6; F5 selesai, benchmark F6 beku §7; F4 selesai + pembekuan B/orchestrator §7; uji K3 dev §7 F3; Blueprint v3 diadopsi 25 Nov §7, status DGX §6d). Angka terakhir
> diverifikasi 7 November 2026 untuk pipeline v1 (audit akses tool Agent B dan jalur `cli_sandbox`, lihat §6d; GATE 2 §6c;
> sebelumnya 5 Nov §6b, 2 Nov §6); angka v3 di §5 dan §7 terakhir 27 Nov. Semua angka di sini dijalankan ulang, bukan dikutip dari laporan lama.
>
> **Rencana aktif (sejak 25 Nov 2026):** `VeriFix-Project-Details(new).md` (Blueprint v3). Blueprint itu
> rencana, bukan sumber angka; angka paper di dalamnya berasal dari ringkasan AI dan harus dicek ke PDF.
>
> Dokumen historis yang **tidak berlaku lagi** untuk scope:
> `VeriFix-Project-Details(old).md` (blueprint v2, 5 Okt), `NotebookLMRangkumPaper.md`
> (bagian "relevansi"-nya masih membahas Llama/LoRA/Docker). Peta semua dokumen dan labelnya
> (`ARSIP` / `USANG` di baris pertama): `AGENTS.md`.
>
> **Label v1 / v3 di file ini:** bagian yang hanya berlaku untuk pipeline v1 (Okt–Nov) diberi tanda
> **v1 (arsip)**. Itu riwayat, bukan rencana atau hasil v3.

---

## 1. VeriFix dalam 1 kalimat

VeriFix adalah program yang menerima modul Verilog yang salah, **menunjuk
baris yang kemungkinan salah** (Agent A), **meminta AI memperbaiki baris itu
saja** (Agent B), lalu **membuktikan perbaikannya benar dengan simulasi
testbench** (Agent C). Langkah B dan C diulang sampai lolos atau batas habis.

## 2. VeriFix dalam 1 paragraf

LLM sudah lumayan jago *menulis* Verilog baru, tapi sering ngawur kalau
disuruh *memperbaiki* kode yang sudah ada. Patch-nya kebesaran, merusak
bagian lain, atau kelihatan benar padahal salah fungsi. Paper ARSP
(dicek ke PDF 27 Nov) menemukan 142 dari 145 bug (97,9%) berada di dalam satu fragmen semantik,
jadi perbaikan yang **kecil dan terarah** masuk akal. VeriFix menguji ide itu: **cari dulu lokasinya,
baru perbaiki sedikit, lalu verifikasi dengan simulator.** AI tidak pernah
dipercaya begitu saja. Yang memutuskan benar/salah adalah simulator
(Icarus Verilog) dan testbench yang dikunci dengan hash, supaya AI tidak
bisa "curang".

---

## 3. Scope: dulu vs sekarang

Proposal awal terlalu besar untuk waktu 11 minggu, jadi dipangkas pada 5 Okt 2026.

> **v1 (arsip) untuk kolom ketiga.** Kolom itu = keputusan v1 (5 Okt). Yang berubah di v3 ada di paragraf
> "Perubahan v3" di bawah tabel, model di §7 F0, timeline di §7 (dua semester).

| Aspek | Proposal awal (TIDAK BERLAKU) | **v1 (Okt–Nov)** | Alasan |
|---|---|---|---|
| Model AI | Llama 3.1 8B + fine-tune LoRA | **Model gratis `opencode/big-pickle`** lewat `opencode run` | Fine-tune butuh 1–2 bulan + GPU. Paper HWFixBench: model Verilog hasil fine-tune bisa lebih buruk dari base model |
| Simulator | Verilator | **Icarus Verilog 13.0** (via MSYS2) | Sudah terpasang, cukup untuk modul kecil |
| Lingkungan | Docker | **Langsung di Windows** | Tidak perlu Docker/WSL |
| Benchmark | HDL-FixBench (OpenTitan, CVA6; **paper tidak ditemukan, jangan dikutip**) | **VerilogEval v2** (156 soal) + bug buatan sendiri | HDL-FixBench butuh Docker, dan Icarus tidak bisa compile proyek sebesar itu |
| Agent A | Rule-based + LLM | **Rule-based saja (regex), tanpa AI** | Gratis, cepat, deterministik |
| Durasi | 9 bulan | **11 minggu** (mulai 5 Okt 2026) | Sisa waktu nyata |

**Yang tidak berubah:** 3 agent (Cari → Perbaiki → Cek), loop berulang, dan
prinsip "AI memperbaiki kode yang ada, bukan menulis dari nol".

**Perubahan v3 (diadopsi 25 Nov; F0–F6 selesai per 27 Nov, §7):** pertanyaan riset menjadi "kurva dilusi" (mode lokalisasi ×
panjang modul), Agent A berbasis bukti simulasi (aturan regex v1 tetap disimpan sebagai pembanding `statis`),
Agent B menulis edit cari-ganti, hakim akhir terpisah (stimulus baru + ekuivalensi formal), backend resmi hanya
`http`, dan benchmark bertingkat S/X/O/R. Rinciannya di Blueprint v3 §1 dan §4–§6. Tabel di atas dan §4 masih
menggambarkan kode v1 yang ada sekarang.

---

## 4. Cara kerja pipeline

> **v1 (arsip).** Bagian ini menggambarkan pipeline v1: Agent A regex, ronde + eskalasi, line guard, batas
> 900 s / 15 panggilan. Sebagian berkasnya masih dipakai v3 dan beku (daftar di §7 F4). Alur v3 (kondisi K0–K4,
> tangga, blok EDIT, hakim akhir): Blueprint v3 §4 dan §7 F1–F4 di bawah.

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

## 5. Angka yang sudah diverifikasi (terakhir 27 Nov 2026, F6; angka v1 terakhir 6 Nov)

> **Campuran v1 dan v3.** Baris "Agent A" (resmi, dev, semua 737, acak, tanpa aturan, operator terlemah) =
> Agent A **v1** (regex). Baris "Pipeline", "Efek bocoran", "GATE 2", "Mutu patch", "Run stres", "fase 8" =
> hasil pipeline **v1 (arsip)**, bukan akurasi. Baris "F6" (paling bawah) = hasil **v3** resmi. Angka Agent A v3:
> §7 F3. Dataset, test otomatis, dan kunci anti-curang berlaku untuk keduanya.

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
| Test otomatis | **2917 lulus** (26 Nov malam, + Tier O 950 kunci jawaban, OX400, Tier R). Sebelumnya 1870 (26 Nov, + tangga K3v2 dan replay offline). Sebelumnya 1847 (25 Nov malam, termasuk hakim akhir dan paket bukti F2, termasuk perkakas fase 8, jalur `http` dengan server tiruan, jalur `cli_sandbox`, pengaman `results/v3/`, format edit v3 untuk 737 + 47 kunci jawaban, kebocoran prompt v3, dan loop v3) | `python -m pytest tests -q` |
| Kunci anti-curang | 312 berkas: 156 testbench + 156 referensi (5 Nov) | `python tools/tb_guard.py verify` |
| Pipeline end-to-end (spec asli + Agent C baru) | **13/13 PASS** (3 pasangan Minggu 6 + 10 acak seed 42) — **sampel kecil** | `results/e2e_specfix/`, `results/leak_ablation/` |
| Efek bocoran spec (10 pasangan) | bocor 10/10 vs asli 10/10 — tidak ada beda di sampel ini | `python scripts/leak_ablation.py` |
| Pipeline setelah audit 5 Nov + guard diperketat | **6/6 PASS** di iterasi 1, semua patch 1 baris (3 pasangan Minggu 6 + 3 heldout yang sulit bagi Agent A) — **sampel kecil, dipilih, bukan tingkat keberhasilan** | `results/verify_2026-11-05_guard/` |
| **GATE 2 (split dev, 30 pasangan, 30 soal)** | **LULUS, G1–G5.** 29/30 PASS (selang 95%: 83,3–99,4%), 28 di iterasi 1, 36 panggilan AI, median 22,6 s/pasangan. **Optimistis, jangan dikutip sebagai akurasi VeriFix. Belum bisa dibuktikan bebas dari kebocoran kunci jawaban (§6d)** | `python eval/gate2_report.py --out results/gate2 --manifest eval/gate2_pairs.txt --replay results/gate2_replay2` |
| Mutu patch GATE 2 | 29/29 menyentuh baris bug, 28/29 satu baris, 24/29 sama persis dengan kunci jawaban (5 sisanya diperiksa manual: setara) | idem |
| Run stres (4 pasangan dev, baris bug di luar jangkauan, setelan khusus 2 iterasi/ronde) | **0/4 PASS di ronde 1, 4/4 di ronde 2**, 4/4 menyentuh baris bug. Menguji jalur eskalasi, **bukan tingkat keberhasilan** | `results/gate2_stress_v2/` |
| Pasangan heldout yang pernah dijalankan AI sebelum fase 8 | **6 pasangan** (3 di `results/verify_*`, 3 di `results/leak_ablation/`). `results/e2e_specfix/` hanya berisi soal dev | `tests/test_phase8.py` |
| Sampel fase 8 dan 9 (run fase 8 berjalan sebagian, lihat §7) | 40 pasangan heldout, 29 soal, maks 2 per soal, seed 42. Top-10 Agent A di sampel 97,5% vs 89,8% di pool (hanya 1/40 di luar top-10) | `python scripts/select_phase8_pairs.py`, `eval/phase8_pairs.txt` |
| **F6 Inti (v3, 40 pasangan heldout, 22 soal) — % benar** | S: K0 62,5 / K1 90,0 / K3 90,0 / K4 97,5. X150: K1 70,0 / K3 75,0 / K4 90,0. X400: K1 67,5 / K3 70,0 / K4 80,0. 0 LIMIT (27 Nov) | `python scripts/f6_report.py --out results/v3/f6_inti` |
| **F6 uji utama (McNemar eksak, benar)** | K3 vs K1: S 2:2 p 1,0; X150 3:1 p 0,625; X400 3:2 p 1,0. K4 vs K1: S 3:0 p 0,25; X150 9:1 **p 0,0215**; X400 7:2 p 0,18. 6 uji tanpa koreksi; Bonferroni (0,008) tidak terlewati | idem |
| Panjang modul sampel F6 Inti (baris mentah, 40 pasangan) | S median 38 (17–78), X150 171 (152–187), X400 443 (418–462). Catatan: "253 baris" di F3 = baris pernyataan di dalam fragmen, bukan baris mentah (X400 heldout mentah median 442) | `python scripts/f7_tables.py` → `Documentation/F7/tables/t1_module_lengths.md` |
| F6 Agent A di run (fragmen top-1 memuat bug) | Inti 24/40; Tier O 12/30; Tier R 14/16 | idem + `--out results/v3/f6_o`, `results/v3/f6_r` |
| F6 Tier O / Tier R (eksploratif) — benar | OS K1 20 / K3 19; OX400 K1 12 / K3 13 (dari 30). R K1 8 / K3 8 (dari 16, pasangan identik) | `python scripts/f6_report.py --out results/v3/f6_o` / `f6_r` |

> **Kenapa angkanya beda dengan laporan Minggu 1–6?**
> (Berkas laporannya dihapus dari repo 27 Nov karena hanya turunan Week 1–6 Pelaksanaan. Isi terakhirnya:
> `git show 7c5fdf4:"Documentation/Laporan Progress Minggu 1-6.md"`.)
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

## 6d. Audit akses tool Agent B (6 Nov 2026): BELUM diperbaiki di jalur v1 (v3 hanya memakai `http`, §7 F0)

Sumber: `~/.local/share/opencode/opencode.db` (tabel `session_v2`, `session_message`) dan
`log/opencode.log`, dibaca read-only. Hanya 18 sesi Agent B tanggal 6 Nov yang tersisa,
yaitu yang kena timeout. 85 sesi lain sudah dihapus otomatis, jadi tidak bisa diaudit penuh.

| Temuan | Bukti |
|---|---|
| Agent `plan` memberi model tool `shell`, `read`, `grep`, `glob`, `webfetch`, `websearch` | 18 sesi: 59 shell, 31 read, 19 grep, 17 webfetch, 7 glob, 3 websearch |
| **Model membaca kunci jawaban** | `Dataset/**/*_ref.sv` dan `data/injected/*.json`, termasuk pasangan heldout Prob141, serta `results/` dan kode `src/` |
| **Model mencari solusi di internet** | Solusi HDLBits di GitHub dan blog (sesi soal K-map `mux_in` dan soal reservoir) |
| Sesi yang terhapus juga memakai tool | 8 proses `bash`/`rg` di log tidak cocok dengan sesi tersisa, mis. `rg gshare` di `Dataset` (07:14 UTC). `read` dan `webfetch` tidak tercatat di log, jadi jawaban yang diterima tidak bisa dibuktikan bersih |
| Sesi menjalankan repo, bukan folder scratch | `PWD` berisi path repo mengalahkan `cwd=scratch` (diuji: tanpa `PWD` → scratch, `PWD`=repo → repo). Run 5 Nov tercatat di scratch; 2 Nov dan 6 Nov di repo |
| Timeout 300 s hanya mematikan client | Sesi tetap berjalan di service latar `opencode serve --service`, sampai 3.595 s, dan bertumpuk dengan percobaan ulang |
| Kuota habis jauh lebih cepat dari yang dikira | 100 `opencode run` sebelum error pertama pada 6 Nov (bukan 39). 18 sesi timeout memakai 128 step, 82 sesi lain minimal 1 step, jadi minimal ±210 step. Panggilan `title` tidak ikut terhitung |
| Limit gratis berlaku lintas model | 6 Nov ±13:22 UTC: `glm-5.3-flash-free` dan `deepseek-v4.1-flash-free` juga menjawab `provider.quota` |

Yang aman: tidak ada perintah yang menulis ke repo atau menyentuh kredensial di 18 sesi itu, dan
`python tools/tb_guard.py verify` tetap cocok.

**Dampak:** GATE 2 dan 34 hasil fase 8 tidak bisa dibuktikan bebas dari kebocoran. Jangan dikutip sebagai
hasil resmi, dan fase 8 **jangan** dilanjutkan dengan `--resume` pada jalur ini. Keputusan model dan
pengulangan run menunggu persetujuan user.

> **Riwayat pemilihan model dan mesin, 7–25 Nov (arsip).** Paragraf di bawah ditulis per tanggalnya, dan
> sebagian statusnya sudah terlewati (mis. "belum ada angka baru", "Run F1 menunggu DGX"). Kondisi sekarang:
> model di §7 F0, DGX di paragraf terakhir bagian ini, hasil di §5 dan §7.

**Keputusan user 7 Nov: model tetap `opencode/big-pickle`.** Endpoint gratisnya hanya menerima panggilan dari dalam
OpenCode, jadi jalur barunya tetap `opencode run`, yaitu backend **`cli_sandbox`**, bawaan sejak 7 Nov
(`tests/test_cli_sandbox.py`).

| Bagian | Isi |
|---|---|
| Cara kerja | Tiap panggilan memakai folder kosong baru di luar repo, `opencode.json` berisi izin yang ditolak, `PWD` dihapus, dan `--standalone` supaya timeout ikut menghentikan sesi |
| Ditutup | `shell`, `bash`, `execute`, `webfetch`, `websearch`, `codesearch`, `task`, `skill`, `question`, `external_directory`, `edit`, `write`, `worktree`, `session`, `lsp`. **`execute` (JS dengan `fetch`) tidak ada di temuan audit di atas**, ditemukan saat uji 7 Nov |
| Yang masih ada | `read`, `grep`, `glob`, hanya untuk folder kosong itu |
| Uji dengan model sungguhan (7 Nov) | Diminta membaca file umpan lewat path absolut dan `..`, membaca `AGENTS.md` repo, dan mengakses internet: semuanya gagal, isi file umpan dan `AGENTS.md` tidak muncul. Prob012 (dev): PASS, 1 panggilan, 0 tool (`results/sandbox_smoke/`) |
| Pengaman tambahan | Tool yang selesai dijalankan di luar `read`/`grep`/`glob` membuat jawabannya ditolak (`sandbox violation`). Pemakaian tool dicatat di `<out>/sandbox_tools.jsonl` dan `fix_*.json`. Sesi tidak dihapus |
| Batasan | Menutup semua tool, atau juga `read`/`grep`/`glob`, membuat layanan menjawab 429 `FreeUsageLimitError` walau kuota ada (5 kali, sedangkan kontrol tanpa pembatasan berhasil 5 kali di menit yang sama). Sebabnya tidak diketahui dan aturan layanan bisa berubah. Daftar tool ditulis per nama, jadi cek ulang kalau versi opencode (sekarang v2.0.27) berubah |

**Keputusan user berikutnya, 7 Nov:** pekerjaan dijeda sambil menunggu izin DGX Spark jurusan. Jalur `cli_sandbox` tetap ada
sebagai cadangan. Kalau pindah ke DGX, model dipilih di split dev, GATE 2 dan fase 8 diulang dari awal di folder baru, dan
hasil `big-pickle` tidak digabung.

Status: belum ada angka baru. GATE 2 ulang (`results/gate2_sandbox/`) dijeda pada 21/30 pasangan sejak 10:57, 7 Nov: kuota
gratis benar-benar habis, karena panggilan tanpa pembatasan juga ditolak pada 11:26. Pemakaian hari itu sekitar 40
panggilan, jadi batasnya tidak tetap (6 Nov: 100 `opencode run`). Fase 8 belum diulang di jalur ini. Untuk memutar ulang rekaman lama, set
`FIXER_BACKEND=cli`, karena kunci cache `cli_sandbox` berbeda.

**Jalur `http` (disiapkan 6 Nov, `tests/test_http_backend.py`):** tanpa tool, batas total 300 s, retry SDK
mati, balasan kosong dihitung gangguan layanan, identitas model dicatat di `fix_*.json`. Prompt, guard,
batas, Agent A, dan kunci cache jalur `cli` tidak berubah. **Baru diuji dengan server tiruan, belum dengan
model sungguhan**, jadi belum ada angka baru. Pengaturan lewat env: `FIXER_BACKEND=http`, `ZEN_BASE_URL`,
`FIXER_MODEL`, `FIXER_API_KEY`, `FIXER_SEED`, `FIXER_PROVIDER` (khusus OpenRouter), dan sejak 25 Nov
`FIXER_REASONING_EFFORT` (mis. `none` untuk mematikan thinking; hanya dikirim dan masuk kunci cache kalau diisi). Kandidat mesin: DGX Spark
128 GB jurusan, cadangan OpenRouter.

**Akses DGX (9 Nov):** akun `s111310521` aktif, SSH memakai kunci, sudah masuk grup docker. Kuota disk **soft 15 GB, hard 20 GB**.
Bobot GGUF Q4 kandidat: Qwen3.8-27B ±16,5–17,8 GB, Qwen3-Coder-Next ±48 GB, GPT-OSS-120B ±63 GB (angka Hugging Face dan situs pihak
ketiga, belum diukur di mesin). Jadi perbandingan 3 model belum muat di kuota ini. User sudah bisa login dan membuka tunnel `ssh -L` port 11000 (dilaporkan user, 9 Nov).
Pemeriksaan mesin (9 Nov, output dari user): ada container Ollama bersama di port 11434 berisi `qwen3.8:latest` (27B Q4, 17,7 GB),
`qwen3.6:35b-a3b` (35B Q4, 22,6 GB), dan `gemma4:26b-a4b-it-qat` (15,6 GB), jadi bobot ini tidak memakai kuota pribadi. Qwen3-Coder-Next dan
GPT-OSS-120B tidak ada di sana. Port 11000 di DGX berisi aplikasi lain, bukan API model, jadi tunnel harus ke 11434.
Uji `qwen3.8:latest` di Ollama bersama (9 Nov, output dari user): `size_vram=0` (jalan di CPU), `context_length=262144`, sekitar 0,5 token/detik.
Soal XNOR kecil: dengan thinking tidak selesai dalam 150 detik (dan timeout di 300 detik pada percobaan non-stream), tanpa thinking (`reasoning_effort: none`) selesai 73 detik.
Kecepatan ini belum layak untuk run, jadi belum ada hasil pipeline atau angka akurasi dari DGX.
Penyebab yang terlihat (9 Nov): container baru dengan `--gpus=all` gagal CUDA (`No CUDA GPUs are available`), padahal `nvidia-smi -L` masih menampilkan GPU, dan `nvidia-smi` menunjukkan `ERR!`. Log Ollama 21 Okt masih menunjukkan model masuk penuh ke GPU. Akar masalahnya belum diketahui dan kemungkinan butuh admin.

**Uji model gratis OpenRouter (10 Nov):** jalur `http` terbukti jalan dengan model sungguhan. Pada 10 pasangan dev yang soalnya tidak dipakai GATE 2, `nvidia/nemotron-3-ultra-550b-a55b:free` 10/10 PASS (16 panggilan) dan `cohere/north-mini-code:free` 8/10 PASS (30 panggilan). `google/gemma-4-26b-a4b-it:free` gagal 429 dari provider. Ini hasil pemilihan mesin di split dev, **bukan akurasi**, dan selisih 2 dari 10 belum berarti. Model untuk GATE 2 ulang dan fase 8–9 belum diputuskan. Rincian: `Documentation/Week 8/Pelaksanaan.md`.

**Endpoint Modal (10 Nov):** `verifix-qwen38`, dari `Qwen/Qwen3.8-27B` revisi `1d4bf0f2ff6012fd82039f2fa52739d0dd7c60c0`,
GPU preset H200 (sekitar $4,6–4,9/jam), turun sendiri ke nol saat tidak dipakai. Belum pernah menerima request dari
pipeline, dan belum pasti apakah kredit $30 menanggungnya. Rincian: `Documentation/Week 8/Pelaksanaan.md`.

**DGX, 25 Nov (output dari user):** `nvidia-smi` tidak lagi menunjukkan `ERR!` (68°C, sebelumnya 85°C), dan ada
proses yang memakai memori GPU, antara lain `llama-server` 14,6 GB dan beberapa `python`. Utilisasi GPU 95%, jadi
GPU sedang dipakai bersama. Ollama bersama di port 11434 tidak sedang memuat model (`/api/ps` kosong), jadi
`llama-server` itu bukan dari server ini atau sudah lepas. Digest model kandidat: `qwen3.8:latest` `aaee06c39dcf`
(17,7 GB), `qwen3.6:35b-a3b` `a7eb95c53bcf` (22,6 GB), `gemma4:26b-a4b-it-qat` `2dd70431afed` (15,6 GB).
Uji kecepatan (25 Nov, output dari user, prompt XNOR pendek, `think: false`, maks 200 token, GPU sedang dipakai
bersama): `qwen3.8:latest` (27,3B Q4_K_M) **masuk penuh ke GPU** (`size_vram` = `size` = 18,6 GB), muat 16,1 s,
**5,6 token/detik** (46 token). `qwen3.6:35b-a3b` muat 101,9 s, 1,6 token/detik (44 token), lebih lambat dari dugaan
untuk model MoE; `size_vram`-nya tidak dicek dan model 27B masih termuat saat itu, jadi sebabnya belum diketahui.
Sampelnya kecil dan GPU sedang rebutan, jadi ini **bukan angka kecepatan resmi**.
Lewat tunnel `ssh -L 11435:localhost:11434` (dibuka user, 25 Nov): **pipeline v1 Prob012 (dev) PASS**, 1 panggilan,
32,3 s termasuk memuat model, 455 token masuk / 40 keluar, `finish_reason=stop`, tanpa blok thinking
(`FIXER_REASONING_EFFORT=none`), `results/dgx_smoke/`. Uji uji coba, bukan angka. Kecepatan baca prompt (API native, 20
token keluar): 2.596 token dalam 16,1 s (162 token/detik) dan 10.426 token dalam 50,3 s (207 token/detik); token keluar
turun ke 3,4 dan 2,5 token/detik pada konteks sepanjang itu. Akibatnya: menulis ulang modul ratusan baris (ribuan token
keluar) tidak muat di batas 300 s, jadi di DGX format edit v3 wajib, dan K0 `regen` di tier X tidak layak.
**DGX tidak terjangkau sejak sore 25 Nov** (output dari user: `ssh` dan `Test-NetConnection` port 22 timeout, ping gagal,
dari jaringan yang sama dengan tunnel yang berhasil siang harinya). Penyebab belum diketahui. Run F1 menunggu DGX.
**Perbandingan 10 pasangan dev (25 Nov), aturan sama dengan 10 Nov kecuali thinking mati:** Qwen3.8 di DGX 9/10 PASS,
9/10 PASS ronde 1 menyentuh baris bug (Nemotron 9/10 dan 10/10), 24 panggilan, 19 menit, 0 gangguan layanan. Gagal:
`Prob113` (`FAIL max_iters`, jawaban yang sama diulang). Selisihnya belum berarti; ini pemilihan mesin, **bukan akurasi**.
`results/dgx/compare_qwen38/`, rincian `Documentation/Week 8/Pelaksanaan.md`.
**DGX sebagai mesin komputasi (27 Nov, `Documentation/DGX/Pelaksanaan.md`):** aarch64, 20 core, RAM 121 GB. Icarus 13.0 (tag `v13_0`) dan
Yosys 0.66 (tag `v0.66`, pohon source identik dengan build laptop) di-build tanpa sudo di `~/vfx` (±2,7 GB dari kuota 15 GB).
Di DGX: **2918/2918 tes lulus**, dan **replay offline 719/719 rekaman identik** dengan laptop (k3_dev, f4_ladder, F6 Inti/O/R).
Angka resmi tetap dari laptop. Akses: user memuat kunci ke ssh-agent (`~/.ssh/agt.sock`) di Git Bash, lalu AI menjalankan perintah lewat agent itu.

---

## 7. Status fase & sisa jalan

"Minggu" di dokumen lama = **fase kerja**, bukan minggu kalender. Fase 1–6
dikerjakan 5–12 Okt 2026.

**Fase v1 (arsip):**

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
| 7 | **GATE 2:** pipeline jalan otomatis di 30 pasangan + eskalasi | ✅ **LULUS 6 Nov**, tapi perlu diulang di jalur tanpa tool (§6d) |
| 8 | Eksperimen utama: 40 pasangan **dengan** Agent A (dari heldout) | 🔴 **Dijeda sejak ±15:15, 6 Nov.** Kuota gratis sempat habis (sudah pulih saat dicek 7 Nov 10:08, sekitar 15:15 s.d. 20:48 masih habis), dan audit menemukan model bisa membaca kunci jawaban (§6d). 34/40 final, 6 belum final, kelompok sekunder 0/10. Hasil yang ada jangan dikutip. **Jangan `--resume` di folder ini**, karena hasilnya akan tercampur dengan jalur lama. Akun DGX Spark jurusan sudah aktif 9 Nov, tapi run belum dimulai (kuota disk, §6d); jalur `cli_sandbox` dengan `big-pickle` jadi cadangan |
| 9 | Eksperimen pembanding: 40 pasangan **tanpa** Agent A | ⬜ Mode `--no-agent-a` sudah ada, run belum disetujui |
| 10–11 | Laporan + latihan demo | ⬜ |

**Sejak 25 Nov 2026, fase 8–11 digantikan rencana Blueprint v3** (keputusan user). Hasil v1 diarsipkan dan tidak
digabung dengan hasil v3. Mode `--no-agent-a` dari fase 9 setara kondisi K1 `tanpa-lok` di v3.

| Fase v3 | Isi | Status |
|---|---|---|
| F0 | Persiapan: arsip hasil v1, pasang Yosys, kunci backend `http`, putuskan model dan kuota | ✅ **Model diputuskan user 25 Nov: `qwen3.8:latest` (digest `aaee06c39dcf`, 27,3B Q4_K_M) di Ollama bersama DGX, thinking mati (`FIXER_REASONING_EFFORT=none`), seed 42, temperatur 0**, lewat tunnel yang dibuka user. Tanpa kuota harian. ✅ **Selesai 25 Nov:** Yosys 0.66 terpasang (`C:\msys64\ucrt64\bin\yosys.exe`, uji `equiv_make` Prob012: kode sama dan `a == b` setara, kode bug tidak); hasil v1 diberi label arsip di `results/README.md` (tidak dipindah); hasil v3 wajib di `results/v3/` dan `run_pipeline.py` menolak backend selain `http` di sana (`src/official_run.py`) |
| F1 | Eksperimen nol: Tier X400, mode `--oracle-loc` dan `--regen`, K0/K1/K4 di 20 pasangan dev, **Gerbang H** | ✅ **Run 25 Nov malam** (`Documentation/F1/Pelaksanaan.md`, `results/v3/f1/`). Dev, bukan akurasi. S: K1 20/20, K4 20/20, K0 16/20 (12/20 di run pertama karena bug loop K0, dijalankan ulang di `results/v3/f1_k0fix/`). **X400: K4 20/20, K1 17/20, selisih 15 poin = tepat ambang Gerbang H → menurut aturan: lanjut**, tapi hanya 3 pasangan, McNemar p = 0,25, K4 di plafon. Tidak ada lolos-palsu yang terdeteksi: S terbukti SETARA (K0 15/16, K1 19/20, K4 19/20, sisanya TAK-TAHU); X400 formal selalu TAK-TAHU, teks sama persis dengan referensi K1 15/17 dan K4 18/20, sisanya hanya "tidak terbantah". PASS jawaban pertama X400: K4 19, K1 16. **Perluasan pasca-hasil (aturan di-commit sebelum run, `Documentation/F1/Perluasan-Pelaksanaan.md`): 27 pasangan cadangan K4 26 vs K1 24; gabungan 47: K4 46 vs K1 41 = 10,6 poin (6 vs 1 pasangan sumbang, McNemar p = 0,125), jawaban pertama 45 vs 38 → menurut aturan perluasan: F3 langsung.** 0 gangguan layanan. Persiapan: Aturan ditulis sebelum run: `Documentation/F1/Rencana.md`. Perubahan dari blueprint: Tier X memakai nama netral + campur + rangkai (keputusan user), K0 hanya di Tier S, tanpa eskalasi, metrik utama F1 = lolos (hakim akhir baru di F2). X400: **47/48 lolos 4 pemeriksaan §5.2** (`data/stitched/X400/manifest.json`, build deterministik). Penelusuran nama mundur dari output gagal: bug langsung menulis output gagal di 18/20 pasangan F1, kerucut median 3 dari 68 potongan (`scripts/x_tier_cone_stats.py`), jadi umpan balik simulator sudah memberi petunjuk lokasi kuat |
| F2 | Agent C v3: paket bukti, skor bergradasi, hakim akhir | ✅ **25 Nov** (`Documentation/F2/Pelaksanaan.md`). Paket bukti sah 737/737, tanpa nama internal referensi. Formal (Yosys, `clk2fflogic`, X-init): referensi vs referensi 142 SETARA / 14 TAK-TAHU / **0 BEDA**; kode rusak 704 BEDA / 28 TAK-TAHU / 5 SETARA (4 `sens_drop` + 1 `x` eksplisit, titik buta formal, diperiksa manual); X400 kode rusak 42/47 BEDA, SETARA tidak tercapai di 400 baris. Stimulus baru (seed 7001–7003) 156/156 PASS. **benar** = lolos + stimulus baru + bukan BEDA. Sinyal internal DUT belum. Paket bukti belum dipakai di prompt F1 |
| F3 | Agent A v3 berbasis bukti, dibekukan sebelum heldout | ✅ **25 Nov** (`Documentation/F3/Pelaksanaan.md`). Kerucut + Ochiai + jarak, masukan hanya kode + log. Fragmen bug selalu di irisan kerucut (737/737 S, 47/47 + 386/386 + 238/238 X400). Disetel hanya di 386 pasangan X400 dev (bobot Ochiai 1, jarak 1, lint 0; lint tidak menyumbang), **dibekukan di commit `50072b9`**. **Heldout X400 (238): Top-1 fragmen 58,8% / Top-3 81,0% / MRR 0,721**, vs "penulis langsung output gagal" 44,4% / 54,9%, v1 29,0% / 48,7%, acak 1,2%. Kerucut median 28 dari 253 baris. Heldout S (272): v3 59,3% vs **v1 71,7%** (v1 menang di modul pendek, sesuai dugaan). Lemah untuk bug jauh dari output (`posedge_to_negedge` 18%, `if_negate` 37%). **Uji K3 cepat (26 Nov, dev, 47 X400, aturan di-commit sebelum run `13e00f3`, `Documentation/F3/K3-Pelaksanaan.md`): K3 45/47 vs K1 41 vs K4 46** (K3 vs K1 5:1 sumbang, p = 0,22; K3 vs K4 0:1). Benar (hakim akhir) K3 45/45: stimulus baru semua lolos, formal TAK-TAHU (X400), teks sama dengan referensi 41/45, 2 setara secara jelas (kurung, `~&`), 2 tidak terbantah (Prob070, Prob118, sama dengan F1). PASS jawaban pertama K3 39 vs K1 38 vs K4 45: lokalisasi membantu di 5 pasangan tapi mengurung model di fragmen salah di 4 pasangan `posedge_to_negedge`; tangga menyelamatkan semuanya kecuali Prob121. Top-1 memuat bug 41/47 (dev). Masukan untuk tangga F4, bukan klaim |
| F4 | Agent B v3 (edit cari-ganti, guard v2) + tangga eskalasi | ✅ Format edit dibangun lebih dulu untuk F1 (25 Nov): blok `EDIT a-b / OLD / NEW / END` bernomor baris dengan OLD diverifikasi (bukan cari-ganti murni, karena baris kembar seperti Prob113 ambigu), maks 5 baris, tambah statement boleh (`src/edit_format.py`). 737/737 kunci jawaban S dan 47/47 X400 lolos sebagai edit. **26 Nov (`Documentation/F4/Rencana.md`, commit `f2e438e`, aturan sebelum run):** prompt tetap seluruh modul + log (keputusan user, konteks lokal/paket bukti tidak dipakai); tangga `K3v2` = v1 + (a) edit di luar wilayah yang masih di kerucut dibuka + (b) jawaban mengulang menggeser sisa jadwal naik; replay offline (`run_f1.py --offline`) k3_dev 47/47 rekaman identik tanpa panggilan model. **Uji tangga (26 Nov, `Documentation/F4/Pelaksanaan.md`, dev, 40 pasangan X400_tune baru, 20 Top-1 meleset / 20 kena):** benar meleset K3 15 / K3v2 13 / K1 12, kena K3 17 / K3v2 17 / K1 15; 89/89 lolos juga lolos stimulus baru (0 lolos-palsu, formal TAK-TAHU). K3v2 vs K3 0:2 (p = 0,5) → **menurut aturan: v1 dipertahankan, v2 hasil negatif** (aturan (b) melompati anak tangga 2, tempat v1 lolos). K3 vs K1 total 7:2 (p = 0,18); di lapis meleset K1 lebih sering lolos di jawaban pertama (9 vs 2). Lapis tidak boleh digabung jadi satu rate. ✅ **Selesai 26 Nov. Agent B + orchestrator dibekukan** (tangga `K3` v1) di commit **`2034914`**. **Daftar beku lengkap (mengubah salah satunya membatalkan angka F6):** `src/agent_a_v3.py` + `eval/agent_a_v3_freeze.json`, `src/agent_b_v3.py`, `src/agent_b_fixer.py`, `src/repair_v3.py`, `src/edit_format.py`, `src/agent_c_validator.py`, `src/orchestrator.py`, `src/spec.py`, `src/final_judge.py`, plus data/manifest di `eval/f6_benchmark_sha256.json` |
| F5 | Pembekuan benchmark: Tier O, manifest, uji kelayakan Tier R | ✅ **26 Nov** (`Documentation/F5/Pelaksanaan.md`, rencana `cd05341` sebelum sampel). **Tier O:** 6 operator satu-baris (`src/inject_o.py`, registri terpisah), 950 pasangan sah (`data/injected_o/`); assign_drop dan K2 dicoret (keputusan user). **X150 heldout** 239/272. **Sampel F6 beku sebelum run** (`cea96fc`, hash di `eval/f6_benchmark_sha256.json`): Inti 40 pasangan heldout acak (seed 5150) sah di S/X150/X400; Tier O 30 (5/operator, seed 5151) di OS + OX400; **Tier R layak: 16/21 skenario CirFix satu-modul** (`data/tier_r/`, MIT), sdram 3 dicoret (parameter, inout), 2 gugur (tidak compile; stimulus acak tidak memicu). Tier R: 12/16 kunci jawaban ≤5 baris; hakim akhir waras (benar 16/16 untuk kode benar, 0/16 untuk kode rusak, setelah 2 bug harness reset diperbaiki sebelum run). 4 soal debug VerilogEval menaruh kode di spec (bocor di Tier S lama, 9 pasangan; tidak pernah masuk F6). Replay k3_dev + f4_ladder identik setelah perubahan runner. Tidak ada panggilan model atau evaluasi Agent A di F5 |
| F6 | Eksperimen utama (paket Inti dulu) | ✅ **26–27 Nov** (`Documentation/F6/Pelaksanaan.md`, rencana `fae2cf2` sebelum run; berkas beku tidak berubah sejak `2034914`; 0 LIMIT: Inti 400, O 120, R 32 run). **Inti (40 pasangan heldout, % benar):** S K0 62,5 / K1 90,0 / K3 90,0 / K4 97,5; X150 K1 70,0 / K3 75,0 / K4 90,0; X400 K1 67,5 / K3 70,0 / K4 80,0. **Utama K3 vs K1:** 0 / +5 / +2,5 poin (S/X150/X400), semua p ≥ 0,6, selang klaster memuat 0 → **tidak terdeteksi bahwa Agent A + tangga membantu**. **Utama K4 vs K1:** +7,5 (p 0,25) / **+20 (p 0,0215, selang 5,0–35,9)** / +12,5 (p 0,18, selang 2,7–23,1) → arah sama di ketiga tier (3:0, 9:1, 7:2), signifikan hanya di X150 dengan uji rencana (McNemar), dan tidak lolos koreksi Bonferroni untuk 6 uji. Agent A top-1 memuat bug 24/40. Eksploratif: K3 vs K4 −7,5/−15/−10; K0 vs K1 (S) −27,5 poin p 0,019. **Tier O** (eksploratif): OS K1 20 / K3 19, OX400 K1 12 / K3 13 dari 30; top-1 hanya 12/30. **Tier R:** K1 8/16 = K3 8/16, pasangan identik (top-1 14/16). Lolos-palsu 5 dari 402 PASS. **Temuan 27 Nov:** hakim akhir bergantung waktu dinding (Yosys >300 detik → TAK-TAHU → benar), sehingga sel bisa bergeser ±1 (S K3, X150 K4 36→37 saat dinilai ulang); keputusan user: angka resmi tetap, uji ketahanan tanpa batas waktu menyusul di DGX. **Uji ketahanan selesai 6 Des** (402 PASS dinilai ulang tanpa batas waktu Yosys, batas memori 16 GB): 0 BEDA baru; O dan R identik; Inti 3 sel +1 (S K3 37, X150 K4 37, X400 K4 33), penyebabnya bukan Yosys tetapi stimulus baru yang gagal saat beban tinggi (batas waktu Icarus 90/180 detik, tidak bisa dipastikan); hanya 2 dari 5 lolos-palsu resmi yang bisa direproduksi; arah keenam uji utama tetap. TAK-TAHU Inti 214 = 121 batas 24 langkah + 93 Yosys berhenti tanpa putusan (kehabisan memori pada sampel). Rincian `Documentation/F6/Pelaksanaan.md` § "Hasil uji ketahanan", tabel `Documentation/F7/tables/t9_judge_robustness.md`. Hasil `results/v3/f6_{inti,o,r}/f6_report.md`, `f6_robust.md` |
| F7 | Laporan dan demo | 🟡 Rencana 27 Nov (`Documentation/F7/Rencana.md`). **27 Nov:** kutipan dicek ke PDF (`Documentation/F7/Kutipan.md`, HDL-FixBench dihapus); grafik + tabel dari skrip (`scripts/f7_figures.py`, `scripts/f7_tables.py`); **draf laporan English** `Documentation/F7/Report-Semester1-draft.md` (§6.7 uji ketahanan hakim diisi 6 Des). **F7a** (semester 1): laporan + slide English, format bebas, dari hasil F0–F6. **F7b** (semester 2): demo FPGA rem darurat, kode rusak vs hasil VeriFix, di folder `demo/` terpisah dari benchmark; model papan belum diketahui. Riset semester 2 belum diputuskan |

**Timeline (koreksi user 27 Nov):** proyek berjalan **dua semester**. Final term semester 1 (±20 Des 2026): laporan + slide
semester 1 (F7a, English). Demo FPGA di final term semester 2 (±awal Juni 2027), proyek selesai ±Mei 2027 (F7b).
Perkiraan lama "selesai ±20 Des 2026" tidak berlaku. Rencana: `Documentation/F7/Rencana.md`.

**Inti risetnya (v3) ada di F6: K3 (Agent A + tangga) vs K1 (tanpa lokasi), dengan K4 (lokasi orakel) sebagai batas atas.**
Metrik utama: **benar** (lolos testbench + stimulus baru + bukan BEDA formal). Hasilnya di §5 dan `Documentation/F6/Pelaksanaan.md`.
(Sebelum 25 Nov: fase 8 vs 9 dengan metrik PASS ronde 1, sudah diganti.)

---

## 8. Target angka v1 (arsip)

Target ini dari rencana v1. Hasil v3 resmi: §5 (baris F6) dan §7 F6.

| Ukuran | Target | Pembanding |
|---|---|---|
| Lokalisasi Top-3 | 55–70% | **71,7%** (heldout) ✅ |
| Bug berhasil diperbaiki | 30–50% (target v1, dicabut) | ~~HDL-FixBench 40,3%~~ tidak terverifikasi (paper tidak ditemukan), jangan dikutip. Pembanding terverifikasi: CirFix 16/32 benar (PDF dicek 27 Nov). GATE 2 29/30 di split dev (v1, bukan angka resmi). **F6 (v3, heldout, % benar K3):** S 90,0, X150 75,0, X400 70,0; Tier O 63,3/43,3; Tier R 50,0 |
| Testbench tidak pernah diubah AI | 100% | Dijamin `tb_guard` |
| Waktu per perbaikan | < 1 menit | GATE 2: median 22,6 s, 23/30 di bawah 60 s, maks 1091,8 s. Satu panggilan AI bisa sampai batas 300 s |

---

## 9. Keterbatasan (jujur)

Butir 3, 4, 7, 8, 9, 10 = pipeline **v1 (arsip)**. Butir 1, 2, 5, 6, 11–14 berlaku untuk v3.

1. Bug Inti **sintetis** (mutasi otomatis, 12 jenis). **Sejak F6 (27 Nov)** Agent A juga diuji di luar 12 operator itu:
   Tier O (6 operator baru) top-1 memuat bug 12/30, Tier R (16 bug CirFix buatan manusia) 14/16. Tier R kecil dan modulnya pendek.
2. Modul-modulnya kecil (soal latihan VerilogEval), bukan chip nyata.
3. **(v1 saja; v3 memakai seed 42 + temperatur 0 dan mencatat token.)** Model gratis via CLI: `temperature=0` tidak bisa dipaksakan, sehingga
   hasilnya bisa beda tiap dijalankan. Diredam dengan replay cache.
4. (v1 saja) Token tidak tercatat (backend CLI tidak mengembalikan usage).
5. Feedback Agent C sebatas petunjuk testbench per output (output mana yang salah,
   berapa kali, kapan pertama), tanpa nilai sinyal. (Sebelum 5 Nov hanya
   "mismatch detected at time #5".)
6. Testbench tertentu tidak bisa melihat bug timing (contoh: Prob053).
7. Eskalasi (sejak 6 Nov) hanya memperlebar daftar ke semua baris kode, karena Agent A
   deterministik dan aturannya dibekukan. Dengan batas 900 s, pasangan yang baris bug-nya
   di luar daftar bisa kehabisan waktu sebelum ronde 2.
8. (v1; di v3 model dipilih user 25 Nov: `qwen3.8:latest`) Eksperimen pemilihan model (3 model × 10 soal) belum dilakukan.
   Model yang dipakai sekarang `big-pickle` karena tersedia dan gratis.
9. Line guard (5–6 Nov) hanya mengizinkan perubahan token di dalam baris curiga,
   maks +3 token per baris. Ini cocok untuk bug mutasi satu token di dataset, tapi
   akan terlalu ketat untuk bug nyata yang perbaikannya butuh statement baru. Guard
   berbasis sintaks juga tidak bisa menutup semua trik penetralan, jadi analisis
   tetap memeriksa apakah patch menyentuh baris bug.
10. Timeout model sering muncul saat baris bug tidak ada di daftar curiga (sampel kecil,
    penyebabnya masih dugaan). Latensi model juga berubah-ubah antar-run. Sesi yang timeout
    terlihat memakai banyak tool (§6d); kaitan keduanya belum dibuktikan.
11. Hakim formal (Yosys) punya dua titik buta: sensitivity list yang tidak lengkap dan nilai `x` eksplisit di kandidat
    dinilai SETARA walau simulasi berbeda (5/737 kode rusak, F2). Di modul 400 baris, SETARA tidak tercapai, jadi
    "benar" di Tier X bertumpu pada stimulus baru dari generator yang sama dengan testbench umpan balik.
12. Tier X400 dangkal: di 18/20 pasangan F1, baris bug langsung menulis output yang gagal, dan umpan balik simulator
    menyebut output itu. Desain nyata biasanya lebih dalam.
13. Dengan seed 42 dan temperatur 0, jawaban ulang sering identik walau riwayat percobaan yang ditolak dikirim.
    Anggaran 5 jawaban kira-kira setara dengan beberapa percobaan berbeda saja.
14. F6: N = 40 pasangan (22 soal) cukup untuk efek ±20 poin, tidak untuk ±5 poin. "K3 tidak membantu" berarti
    tidak terdeteksi, bukan terbukti nol. Agent A beku kurang general ke operator baru (Tier O top-1 12/30).

---

## 10. Glosarium singkat

Definisi "Top-1 / Top-3" (per baris), "Line guard", dan "Eskalasi" di bawah = **v1 (arsip)**. Istilah v3
(K0–K4, tangga, blok EDIT, benar / BEDA / SETARA / TAK-TAHU, Tier S/X/O/R, lolos-palsu): Blueprint v3 §4–§6
dan §7 F1–F6.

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
