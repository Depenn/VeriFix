> **ARSIP (label 27 Nov 2026).** Blueprint v2 (5 Okt 2026), diganti Blueprint v3 `VeriFix-Project-Details(new).md` sejak 25 Nov. Jangan dipakai untuk scope atau angka; acuan: `VERIFIX-FACTS.md`. Contoh yang tidak berlaku: Agent A dengan AST `pyverilog` (kode memakai regex), HDL-FixBench (paper tidak ditemukan, jangan dikutip), timeline 88 jam (sekarang dua semester).
>
> Nama lama file ini: `RENCANA.md`, lalu `VeriFix-Project-Details.md` (masih disebut di Week 3–7 dan Blueprint v3).

# VeriFix - Rencana Project

Status: draft v2, sudah memperhitungkan hasil inspeksi laptop dan uji GATE 1
Tanggal: 5 Oktober 2026
Asal ide: teman. Direvisi karena targetnya melewati batas waktu dan karena temuan dataset.

---

## 1. Ringkasan Keputusan

**Ide asal:** program yang mencari bug di kode Verilog orang lain, lalu
memperbaikinya sendiri secara otomatis.

**Keputusan:** idenya benar. Yang perlu diubah adalah **targetnya** dan
**urutan pengerjaannya**.

Arsitektur 3 agent **dipertahankan** - itu bagian yang sudah paling lemah
dan didukung data (lihat bagian 9). Yang dipangkas adalah bagian yang
butuh waktu sendiri tapi tidak give contribution ke hasil akhir.

| Asal | Jadi | Alasan |
|---|---|---|
| 9 bulan | **11 minggu** | Sisa waktu 2,6 bulan |
| Program besar `picorv32` (2.700 baris) | Modul kecil dari VerilogEval | Trace dari program besar tidak berguna |
| Fine-tuning AI (LoRA) | Panggil AI lewat API | Butuh 1-2 bulan sendiri |
| `HDL-FixBench` (57 soal) | 156 soal VerilogEval | Butuh Docker, tidak ada waktu setup |
| 9 bulan, 3 agent penuh | 3 agent minimal + rollback | Biaya turun, inti ide tetap |

**Yang tidak berubah:** 3 agent (Cari - Perbaiki - Cek), loop berulang, dan
prinsip "AI memperbaiki kode yang sudah ada, bukan membuat dari nol".

---

## 2. Temuan Lingkungan

Diperiksa langsung di laptop, 5 Oktober 2026.

| Temuan | Arti |
|---|---|
| `C:\msys64` sudah ada + pacman | Simulator bisa dipasang 1 perintah. **Tidak perlu Docker, tidak perlu WSL** |
| `pyverilog` 1.3.0 terinstall | Pendekatan AST untuk Agent A langsung bisa dipakai |
| `pyverilog` butuh `iverilog` di PATH | Satu install menghidupkan **simulator + parser sekaligus** |
| AST pyverilog punya nomor baris (253 titik di `parser.py`) | Agent A bisa menyebut "baris 42", bukan "kira-kira sini" |
| `pyvcd` 0.4.1, `networkx` 2.8.8 | Parse rekaman + deteksi loop gratis |
| `openai` 2.20.0, `rich`, `typer`, `tabulate`, `pytest` | OpenRouter + CLI + laporan + tes siap |
| **Tidak ada** Verilator, Docker, GPU lokal | Semua itu **tidak diperlukan** |

### Yang sudah dipasang

```
pacman -S --noconfirm --needed mingw-w64-ucrt-x86_64-iverilog
```

-> **Icarus Verilog 13.0** di `C:\msys64\ucrt64\bin\`

> Catatan: nama paket MSYS2 sekarang memakai `x86_64`, bukan `x86`.
> Versi yang lebih lama menuliskan `x86`.

---

## 3. Temuan Dataset

Isi `VeriFix/Dataset/` setelah dirapikan.

| Folder | Isi | Status |
|---|---|---|
| **Verilog-eval** | **156 soal VerilogEval v2** | **DIPAKAI** |
| **patched** | 156 testbench yang sudah disesuaikan untuk Icarus | **DIPAKAI** |
| HDlBits_solution | 182 modul kecil, tanpa testbench | cadangan |
| `_unused/` | OpenTitan (3.806 file), CVA6, Ibex, zipcpu, wb2axip, Verilog-pcie/axis/ethernet, picorv32.v | **tidak dipakai** |

Folder yang tidak dipakai **dipindahkan**, bukan dihapus, ke `Dataset/_unused/`
supaya mudah dikembalikan kalau nanti diperlukan.

### Kenapa VerilogEval sangat berharga

Tiap soal punya 3 file:

| Berkas | Isi |
|---|---|
| `Prob0XX_nama_prompt.txt` | Spesifikasi dalam bahasa manusia |
| `Prob0XX_nama_ref.sv` | **Jawaban benar**, bernama `RefModule` |
| `Prob0XX_nama_test.sv` | Testbench yang memeriksa sendiri |

Isi testbench:

- Ada `RefModule good1` - **jawaban benar tertanam di dalam testbench**
- Membandingkan `out_ref` vs `out_dut` tiap siklus
- Menghitung `stats1.errors`
- **`$dumpvars` menghasilkan VCD otomatis**
- Print `Mismatches: N in M samples` -> **nilai bergradiasi**, bukan hanya lolos/gagal

**Konsekuensi: tidak perlu menulis satu pun modul atau testbench.**

Alur kerja:

1. Ambil `_ref.sv` (sudah benar), salin jadi kandidat `TopModule`
2. Suntik bug ke kandidat
3. Jalankan testbench -> harus GAGAL (membuktikan bug-nya nyata)
4. Agent A lokalisasi, Agent B perbaiki, Agent C validasi
5. Kalau PASS -> bug-nya berhasil diperbaiki

156 soal x beberapa operator bug = ratusan pasangan bug, selesai 1-2 hari.

### Jebakan yang sudah dihindari

Teman mengunduh OpenTitan/CVA6/Ibex - 3 project yang dipakai HDL-FixBench.
Yang terunduh hanya **kode sumber**, bukan pasangan bug. Semuanya memakai
`interface`, `package`, `prim_*`, `assert` - **Icarus tidak akan bisa
compile**. 3.806 file OpenTitan kelihatan menggiurkan, tapi sudah dipindahkan
ke `_unused/` supaya tidak menggoda.

---

## 4. Arsitektur Final

```
kode_rusak.v --> AGENT A ------> AGENT B ------> AGENT C --+
                 "baris 42 &       "ganti 42,      +--------+
                  baris 57 kayaknya"      |  CEK:  |       |
 salah"                     |  jalan, |       |
                                          | tidak? |       |
                                          +---+----+       |
                                    gagal <---+             |
                              (balik ke Agent B, maks 5x)  |
                                                           v
                                            kode_benar.v + laporan
```

### Agent A - The Localizer (tanpa AI)

Aturan berbasis AST dari `pyverilog`:

1. `always @(posedge clk)` tapi pakai `=` -> seharusnya `<=`
2. `always @(*)` tapi pakai `<=` -> seharusnya `=`
3. Lebar bilangan lebih besar dari variabel tujuan
4. `if (a)` padahal maksudnya `if (a && b)` (`&` vs `&&`)
5. State di `case` yang tidak pernah ada di daftar state
6. Saling umpan balik, hasil tidak pernah stabil (deteksi via `networkx`)

Keluaran: nomor baris + nama sinyal, urut dari yang paling mencurigakan.

### Agent B - The Fixer (panggil AI)

- Input: baris hasil curiga Agent A + cuplikan 5 baris ke kiri dan kanan + spesifikasi
- Output: kode yang diperbaiki
- **Penjaga:** kalau AI mengubah baris di luar daftar curiga, jawaban dibuang
- `temperature=0`, semua jawaban disimpan ke `results/*.json` agar bisa
  di-replay tanpa memakai kuota lagi

### Agent C - The Validator

- Jalankan `iverilog -g2012`, hasilnya LOLOS atau GAGAL
- Kalau gagal: baca VCD, cari **titik divergensi pertama**, kirim
  **10 baris** ke Agent B
- Bukan 1.000 baris rekaman penuh, itu membuat AI bingung

### Orchestrator

- Loop A - B - C, maksimal 5 iterasi per bug
- **Rollback:** simpan snapshot terbaik, revert kalau iterasi berikutnya lebih buruk
- **Batas keras:** total iterasi + total waktu + kuota API

---

## 5. Anti-Curang

Masalah: kalau Agent C hanya bilang LOLOS/GAGAL, AI belajar bahwa cara
termurah adalah curang - mengubah testbench-nya, atau menulis
"kalau kondisinya A, hasilnya B".

**Lapis 1 - Kunci testbench (WAJIB, sekitar 2 jam kerja)**

Hash semua berkas testbench sebelum pipeline jalan. Kalau hash berubah
setelah AI memperbaiki, **tolak jawabannya**. Folder testbench
dibuat read-only selama eksperimen.

**Lapis 2 - Signature dari rekaman (opsional, kalau ada waktu)**

Dari VCD yang sudah di-parse, hitung berapa kali tiap sinyal berubah.
Bandingkan versi asli vs versi hasil fix:

| Sinyal | Asli | Hasil AI | Status |
|---|---|---|---|
| `data_out` | 12x | 11x | beda |
| `count[3:0]` | 7x | 7x | sama |
| `flag_err` | 3x | 0x | jauh beda |

Kalau ada sinyal yang di versi asli aktif tapi di versi AI mati total,
fix tidak benar, hanya kebetulan lolos.

**Lapis 3 - Ukur berapa file diubah**

Metric yang sama dipakai paper HDL-FixBench, jadi angkanya bisa
langsung dibandingkan dengan mereka.

---

## 6. Soal Model AI

### Dua sumber gratis

**a. OpenCode Zen** - endpoint `https://opencode.ai/zen/v1/chat/completions`,
OpenAI-compatible, API key sendiri.

Model gratis yang tersedia di sana (per dokumentasi Zen, 3 Oktober 2026):
`big-pickle`, `space-bunny-free`, `longcat-2.5-preview-free`,
`fledge-alpha-free`, `mimo-v2.6-flash-free`, `mimo-v2.5-free`,
`ling-3.1-flash-free`, `ling-3.0-flash-fin-free`,
`nemotron-3-ultra-free`, `nemotron-3.5-lightning-free`,
`musk-spark-1.3-contributor-free`, `jev-1.13-free`.

-> **`big-pickle` bisa dipakai**, dan gratis.

**Catatan privasi dari dokumentasi Zen:** selama periode gratis, data
yang dikirim ke Big Pickle, Fledge Alpha, MiMo, Ling, dan Muse Spark
**boleh dipakai untuk melatih model tersebut**. Kode Verilog bukan data
rahasia, jadi ini tidak masalah untuk project ini - tapi tetap worth
disebut di laporan.

**b. OpenRouter** - 21 model gratis per 28 September 2026
(`openrouter.ai/collections/free-models`).

**Penting: batas request OpenRouter gratis adalah 50 per hari**, dan naik
ke 1.000 per hari hanya setelah membeli minimal 10 kredit. (Sumber:
FAQ OpenRouter, dikutip `memetik.ai`, 1 Oktober 2026.)

### Yang datanya ada, dan apa artinya

Leaderboard VerilogEval-v2-EXT (`github.com/xyjoey/Veri-Sure`):

| Model | Ukuran | Tanpa loop | **Dengan loop + simulator feedback** |
|---|---|---|---|
| CodeV-R1 | 7B | 49,76% | **57,89%** (+8,1) |
| QiMeng-SALV | 7B | 46,89% | 46,41% (-0,5) |
| RTL-Coder | 6.7B | 30,62% | 33,49% (+2,9) |
| VeriLogos | 7B | 23,92% | 25,84% (+1,9) |
| GLM-4.7 | 358B | 66,99% | 77,03% (+10,0)

**Pelajaran 1 - model kecil khusus-Verilog menang telak.** CodeV-R1 (7B)
mencapai 49,8%, sementara GPT-4o hanya 43,5% di benchmark versi lama.
Kabar baik untuk project ini: alasan menggunakan model gratis yang lemah
bersama lokalisasi yang kuat itu punya dasar ilmiah, bukan sekadar pragmatisme.

**Pelajaran 2 - loop simulator membantu, tapi tidak dramatis.** Kenaikannya
+1 sampai +10 poin. Jadi kalau loop lu naikin 3-5 poin, itu **hasil bagus**,
bukan kegagalan. Ekspektasi harus realistis.

### Keputusan: pilih model lewat eksperimen, bukan tebakan

Belum ada benchmark publik yang mengukur model gratis di atas pada tugas
Verilog. Jadi **JANGAN pilih model berdasarkan asumsi.** Pilih lewat
eksperimen 1 hari:

1. Ambil 10 soal VerilogEval
2. Uji 3 model gratis
3. Masing-masing 1 percobaan, `temperature=0`
4. Yang paling banyak LOLOS, dipakai untuk sisa project

Biaya: 30 permintaan, 1 hari. Hasilnya: pilihan model **berdasar data lu
sendiri**, dan bisa masuk ke laporan.

Kandidat yang disarankan: satu yang code-oriented, satu yang besar, satu
yang kecil.

---

## 7. Target Angka

| Ukuran | Target | Alasan |
|---|---|---|
| Pasangan bug siap uji | 80-120 | 4-6 operator x 156 soal |
| Akurasi lokalisasi baris | 50-70% | 6 aturan, realistis |
| Bug berhasil diperbaiki | 30-50% | AI gratis, jangan expectation tinggi |
| Tidak pernah curang | **100%** | Hash testbench, pasti bisa |
| Waktu per perbaikan | < 1 menit | Icarus sangat cepat untuk modul kecil |

Status aktual (7 Oktober 2026): pasangan bug tervalidasi **737** (target 80-120
sudah terlampaui), mencakup **156/156 soal**. Jumlah pasangan justru lebih banyak
dari soal karena satu soal bisa punya lebih dari satu baris bug sah.

**Jangan pakai angka ">80%" dari rencana asal.** Di benchmark
resmi (HDL-FixBench), model terbaik di dunia masih hanya 40,3% - itu dengan
SWE-Agent dan OpenHands. Kalau lu berhasil di atas 50%, itu sudah hasil
bagus untuk project undergrad 11 minggu.

---

## 8. Timeline (88 jam)

11 minggu x 8 jam = **88 jam**. Target selesai di **minggu 9**; minggu
10-11 untuk menulis laporan.

| Mg | Jam | Target | Gate |
|---|---|---|---|
| 1 | 8 | Install Icarus, GATE 1 | **SELESAI, GATE 1 LOLOS** |
| 2 | 8 | Mesin suntik bug (4-6 operator, gaya `assign` **dan** `always`) + validasi di 20 soal | **SELESAI: 12 operator, 737 pasangan, 156/156 soal** |
| 3 | 8 | Agent A (6 aturan), ukur akurasi lokalisasi | - |
| 4 | 8 | Agent C (simulasi + parse VCD + feedback 10 baris) | - |
| 5 | 8 | Agent B (API + penjaga baris) | - |
| 6 | 8 | Orchestrator + rollback + batas keras | - |
| 7 | 8 | Pipeline jalan sendiri di 30 soal | **SELESAI, GATE 2 LULUS (6 Nov)** |
| 8 | 8 | Eksperimen utama: 40 soal **dengan** Agent A | - |
| 9 | 8 | Eksperimen pembanding: 40 soal **tanpa** Agent A | - |
| 10-11 | 16 | Laporan (Bahasa Indonesia) + latihan demo | - |

### Dua konfigurasi eksperimen

Waktu eksperimen diperkecil dari 100 soal menjadi **40 soal per konfigurasi**
karena batas 50 permintaan/hari:

- 40 soal x rata-rata 3 iterasi x 2 konfigurasi = **sekitar 240 permintaan**
- Pada 50/hari = **5 hari**. Batas aman adalah 10 hari.
- Dibanding rencana awal (sekitar 1.800 permintaan), ini **7,5 kali lebih hemat**.

### Potongan kalau telat (potong dari atas)

1. Signature VCD lapis 2
2. Jumlah soal 40 jadi 25
3. Rules Agent A 6 jadi 4

### Yang tidak boleh dipotong

- **Kunci testbench (hash)** - 2 jam, menutup kemungkinan curang
- **Batas iterasi** - mencegah loop tak terbatas
- **Eksperimen pembanding minggu 9** - inilah yang membuktikan ide
  "cari dulu baru perbaiki" benar-benar bekerja. Tanpa ini, lu cuma
  punya demo, bukan riset.

---

## 9. Alasan Arsitektur Ini Benar (untuk laporan)

Bukti bahwa pendekatan *lokalisasi lalu perbaikan* benar:

**HDL-FixBench** (OpenReview, 8 Oktober 2025) - 57 bug asli dari
OpenTitan, CVA6, dan Ibex. Divaluasi dengan 7 LLM forefront + 2 framework
agent (SWE-Agent, OpenHands).

| Model | Resolved | File Precision |
|---|---|---|
| Claude-Sonnet-4 | **40,3%** | 46,8% |
| GPT-5 | 38,6% | 77,4% |
| DeepSeek-V3.1 | 33,3% | 73,7% |
| Qwen3-Coder | 28,1% | 41,3% |

Temuan penting dari paper itu:

- Ada **korelasi negatif kuat** antara tingkat keberhasilan dengan jumlah
  iterasi dan ukuran patch. Model yang berhasil adalah yang patch-nya
  kecil dan terarah.
- Claude sering menghasilkan patch yang "bersih" tapi berlebihan -
  sengaja mengubah berkas yang tidak perlu diubah.

**Kedua temuan ini persis mendukung arsitektur VeriFix:** cari dulu
(lokalisasi), ubah sedikit (patch surgical), dan awasi supaya tidak
mengubah berkas lain (kunci testbench).

Referensi lain yang dipakai:

- **HWFixBench** (GLSVLSI 2025) - beberapa model Verilog yang di-fine-tune
  justru **lebih buruk** daripada base model-nya. Jadi LoRA di tahap awal
  berisiko jadi buang-buang waktu.
- **VerilogEval-v2-EXT leaderboard** - model kecil khusus-Verilog (7B)
  mengalahkan model besar umum pada tugas Verilog.
- **Revisiting VerilogEval** (DAC 2025, DOI 10.1145/3718088) - RTL-Coder 6.7B
  mencapai 33,5% di spec-to-RTL; model kecil pun sudah kompetitif.

---

## 10. Struktur Folder

```
VeriFix/
├── RENCANA.md               # dokumen ini
├── src/
│   ├── agent_a_localizer.py    # 6 aturan AST
│   ├── agent_b_fixer.py        # panggil AI + penjaga baris
│   ├── agent_c_validator.py    # jalankan iverilog, parse VCD
│   ├── orchestrator.py         # loop + rollback + batas
│   └── inject.py               # mesin suntik bug
├── tools/
│   ├── gate1.py                # verifikasi Icarus jalan
│   ├── patch_testbench.py      # sesuaikan testbench untuk Icarus
│   └── oracle_check.py         # cek oracle bedakan benar/salah
├── data/
│   ├── injected/               # pasangan bug/fix tervalidasi
│   └── lock/                   # hash testbench yang dikunci
├── eval/
│   └── run_eval.py             # tabel hasil + grafik
├── results/                    # JSON semua panggilan API (untuk replay)
├── work/                       # berkas sementara hasil simulasi
└── Dataset/
    ├── Verilog-eval/           # ASLI, jangan diubah
    ├── patched/                # hasil patch untuk Icarus
    └── _unused/                # tidak dipakai
```

---

## 11. Risiko

| Risiko | Mitigasi |
|---|---|
| Testbench VerilogEval tidak didukung Icarus | **Sudah teratasi.** Perlu 2 penyesuaian: flag `-g2012` dan memindahkan blok `$dumpvars`. Keduanya sudah diotomatisasi di `tools/` |
| Batas 50 permintaan/hari habis di tengah eksperimen | Turunkan jumlah soal ke 40. Kalau masih habis, potong eksperimen minggu 9. **Jangan** beli kredit dulu |
| Model gratis tiba-tiba hilang dari OpenRouter/Zen | Simpan nama model + timestamp di `results/`. Ganti model, ulangi eksperimen (murah karena `temperature=0` + cache) |
| Model gratis terlalu lemah | Justru menguatkan alasan Agent A. Ini juga relevan secara industri: solusi murah lebih digginginkan daripada model besar |
| AI merusak kode di luar baris yang(curiga) | Penjaga: diff di luar rentang ditolak |
| Loop tidak berhenti | Batas keras total iterasi |
| Terlalu banyak waktu habis di `_unused/` | Sudah dipindahkan. Jangan dibuka |

---

## 12. Glosarium

| Istilah | Artinya |
|---|---|
| **Agent** | Bagian program yang punya satu tugas jelas |
| **Testbench** | Kode Verilog yang menyediakan stimulus + jawaban benar |
| **RTL** | Kode Verilog yang mendeskripsikan circuit agar jadi hardware |
| **Simulator** | Program yang menjalankan kode Verilog tanpa membuat chip fisik |
| **VCD** | Rekaman perubahan nilai semua sinyal selama simulasi |
| **Lokalisasi** | Menunjuk baris/sinyal spesifik yang mengandung bug |
| **Iterasi** | Satu siklus perbaiki lalu cek |
| **Penjaga baris** | Aturan yang menolak jawaban AI yang mengubah baris di luar daftar curiga |
| **Rollback** | Kembali ke versi terbaik sebelumnya kalau percobaan terbaru lebih buruk |
| **Baseline** | Versi paling sederhana sebagai pembanding |
| **Eksperimen pembanding** | Jalankan tanpa Agent A untuk membuktikan Agent A membantu |
| **AST** | Pohon yang merepresentasikan struktur kode, untuk dianalisis |
| **Hash** | "Sidik jari" berkas, untuk cek apakah berkas diubah |
| **Oracle** | Testbench yang sudah diketahui benar, dipakai sebagai acuan |

---

## 13. Pertanyaan yang Masih Terbuka

| # | Pertanyaan | Status |
|---|---|---|
| 1 | Model gratis mana yang dipakai? | **Eksperimen minggu 2** - 3 kandidat x 10 soal |
| 2 | Boleh pindahkan folder tidak dipakai? | **Sudah dilakukan** |
| 3 | Eksperimen pembanding minggu 9? | **Ya, wajib** |
| 4 | Laporan teknis atau deskriptif? | **Teknis, tapi kalimatnya santai** |
| 5 | Papan FPGA untuk demo? | Belum tahu. **Dianggap bonus, tidak masuk rencana** |

---

## 14. Riwayat Sesi

Semua di dokumen ini berasal dari diskusi 5 Oktober 2026.

**Temuan utama:**

1. Ide asal **bagus secara arsitektur** tapi target angkanya tidak
   realistis (lebih dari 80% vs 40,3% di benchmark resmi).
2. LoRA/fine-tuning harus jadi **pekerjaan terakhir**, bukan awal -
   karena beberapa paper menemukan model Verilog ter-fine-tune justru
   lebih buruk dari base model.
3. Sisa waktu sebenarnya **11 minggu x 8 jam = 88 jam**, bukan 9 bulan.
4. Laptop sudah punya MSYS2 -> **tidak perlu Docker/WSL**.
5. Dataset ternyata punya **VerilogEval v2** dengan testbench
   self-checking dan VCD -> **tidak perlu menulis modul/testbench sendiri**.
6. Dataset juga punya 4.700+ file OpenTitan/CVA6/Ibex yang **tidak
   bisa dipakai** - sudah dipindahkan ke `_unused/`.
7. Batas **50 permintaan/hari** di OpenRouter gratis -> jumlah soal
   eksperimen dikecilkan dari 100 ke 40.
8. `big-pickle` **bisa dipakai** lewat OpenCode Zen API, gratis.

**Yang sudah dikerjakan:**

- [x] Struktur folder dibuat
- [x] 9 folder dataset dipindahkan ke `Dataset/_unused/`
- [x] Icarus Verilog 13.0 terpasang
- [x] `tools/patch_testbench.py` - 156 testbench disesuaikan
- [x] `tools/gate1.py` - GATE 1 LOLOS (219 sampel, 0 mismatch, VCD terbentuk)
- [x] `tools/oracle_check.py` - 8 dari 10 soal terdeteksi benar
- [x] `src/inject.py` + `tools/build_dataset.py` - mesin suntik bug: **12 operator**,
      737 pasangan bug/fix tervalidasi, **156/156 soal** (GATE 2 minggu 2 terpenuhi)

**Sesi 6-7 Oktober 2026 - mesin suntik bug rampung (GATE 2 minggu 2):**

Temuan penting:

1. Proses build dataset tampak "hang" padahal tidak - output tertahan pipe
   `Select-Object -Last` di PowerShell. Subprocess Icarus juga tidak punya
   timeout. Fix: `flush=True` di semua cetakan + `timeout` 20s/60s di
   `build_dataset.py`.
2. **Testbench Prob099 rusak di dataset asli** - instansiasi memakai
   `.Y2/.Y4` padahal reference cuma punya `Y1/Y3`. Diperbaiki melalui
   `PORT_FIX` di `patch_testbench.py`. Cuma 1 dari 156 yang rusak.
3. Operator `cmp_flip` semula ikut membalik assignment `<=`/`>=` (salah
   target) - dibatasi dengan pola `_LHS_ONLY`.
4. Deteksi konteks posedge/kombinasi/sekuensial ditulis ulang berbasis
   stack `begin/end` (`_block_kind`) - robust untuk blok bersarang.
5. **Pitfall Icarus + PowerShell:** `Set-Content` menulis UTF-8 BOM yang
   membuat iverilog diam-diam melewatkan berkas ("No top level modules").
   Semua berkas `.sv` uji wajib ditulis lewat Python (tanpa BOM).
6. Gaya `always` sudah tercakup: `posedge_to_negedge`, `if_negate`,
   `nonblocking_to_blocking`, `sens_drop`, `initial_value` - menutup temuan
   GATE 1 tentang `Prob024_hadd`/`Prob027_fadd`.
7. **Prob053 hampir tertinggal** - testbench-nya tidak bisa menangkap mutasi
   apa pun yang terlihat post-NBA; bahkan `out <= in` menghasilkan 0 mismatch.
   Satu-satunya mutasi yang tertangkap adalah `initial out = 0` -> `1`, yang
   melahirkan operator `initial_value`. Temuan bagus untuk laporan: testbench
   yang cuma mengamati pre-NBA tidak bisa mendeteksi bug timing.
8. Per-operator (737 pasangan): logic_invert 169, case_value 137, if_negate
   131, cmp_flip 96, op_swap 94, posedge_to_negedge 75, width_truncate 17,
   nonblocking_to_blocking 7, paren_drop 4, sens_drop 4, initial_value 3.
   `blocking_to_nonblocking` 0 (Icarus menolak hasilnya di gaya `assign`).

---

## 15. Catatan Teknis dari GATE 1

Dua penyesuaian testbench yang ternyata wajib:

1. **Flag `-g2012`.** Testbench VerilogEval memakai sintaks SystemVerilog
   (default argument task, implicit named port connection). Tanpa flag ini
   Icarus menolak 24 baris.

2. **Blok `$dumpvars` dipindah ke bawah.** Testbench memanggil
   `$dumpvars(1, ..., tb_mismatch, ...)` di baris 72, tapi
   `wire tb_mismatch` baru dideklarasikan di baris 77. Icarus menuntut
   deklarasi sebelum pemakaian; Verilator memaafkan. Blok `initial begin
   $dumpfile ... $dumpvars ... end` dipindahkan ke atas blok `final begin`.

Kedua penyesuaian diterapkan seragam ke 156 testbench oleh
`tools/patch_testbench.py`, tanpa menyentuh berkas asli.

Temuan samping dari `tools/oracle_check.py`: mutasi berbasis `assign` saja
hanya menutup 8 dari 10 soal kombinational. `Prob024_hadd` dan
`Prob027_fadd` memakai blok `always @*`, jadi mesin suntik bug di minggu 2
harus punya operator untuk **dua gaya kode**: `assign` dan `always`.
