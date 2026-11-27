> **ARSIP v1 (label 27 Nov 2026).** Dokumen fase v1 (Okt–Nov 2026), disimpan sebagai riwayat, bukan acuan. Scope, angka, dan status yang berlaku ada di `VERIFIX-FACTS.md`; rencana aktif di `VeriFix-Project-Details(new).md` (Blueprint v3).
>
> Ringkasan di FACTS §6. Angka dev Agent A di sini (89,5% / 0,805) berubah pada 5 Nov menjadi 91,2% / 0,807 (FACTS §5, §6b); heldout tidak berubah. Kesimpulan bahwa PASS "bukan hasil menyontek" tidak bisa dibuktikan, karena sesi 2 Nov berjalan di repo dengan tool (FACTS §6d). Gambar di `gambar/` = potret 2 Nov.

# Perbaikan Validitas Evaluasi (2 November 2026)

**Fase:** beres-beres sebelum GATE 2 (antara fase 6 dan fase 7)
**Commit sebelum perbaikan:** `58a9482` · **sesudah:** lihat `git log`
**Ringkasan satu kalimat:** sebelum menjalankan eksperimen resmi, kami
mengaudit pipeline sendiri. Hasilnya, ada **tiga hal yang membuat angka
evaluasi tidak bisa dipercaya**, dan ketiganya sudah diperbaiki serta
dilindungi oleh test otomatis.

---

## Kenapa ini penting

Klaim riset VeriFix adalah *"lokalisasi dulu membuat AI lebih sering berhasil
memperbaiki bug"*. Klaim itu hanya sah kalau tiga syarat ini terpenuhi:

| Syarat | Komponen | Masalah yang ditemukan |
|---|---|---|
| AI tidak diberi tahu jawabannya | Agent B | **#1** spesifikasi berisi deskripsi bug |
| Akurasi lokalisasi diukur pada data yang belum pernah dilihat | Agent A | **#2** aturan disetel dan diuji pada data yang sama |
| Hakim (simulator) menilai dengan benar | Agent C | **#3** kode yang masih salah bisa dinilai PASS |

Masalah #1 dan #2 ditemukan saat audit dokumen. Masalah #3 justru ditemukan
**saat menguji perbaikan #1**. Ini contoh kenapa verifikasi berlapis itu perlu.

---

## Masalah #1 — Spesifikasi untuk Agent B membocorkan jenis bug

### Temuan
`scripts/run_pipeline.py` mengirim `description` dari file pasangan bug sebagai
"spesifikasi" ke AI. Field itu ditulis oleh **mesin suntik bug**, jadi isinya
adalah kunci jawaban.

| | Yang dikirim ke AI (sebelum) | Yang seharusnya |
|---|---|---|
| Prob012 (XNOR) | `assign dibalik dengan operator NOT` | `The module should implement an XNOR gate.` |
| Prob028 | `kondisi if dibalik` | Spesifikasi latch dari VerilogEval |

### Perbaikan
- Modul baru `src/spec.py` → `load_spec(problem)` membaca spesifikasi asli
  `Dataset/Verilog-eval/<problem>_prompt.txt`. Fungsi ini **sengaja tidak punya
  fallback**: kalau file tidak ada, program error, bukan diam-diam mengirim
  deskripsi bug.
- `scripts/run_pipeline.py` dan `scripts/test_fixer.py` memakai `load_spec`.
- Diperiksa juga: `operator` dan `bug_line` hanya dipakai untuk label/log dan
  tidak pernah masuk ke prompt.

### Pengaman (test)
`tests/test_spec_no_leak.py`, 741 test:
- untuk **semua 737 pasangan**: spec asli ada dan tidak memuat deskripsi bug;
- prompt yang benar-benar dikirim ke AI tidak memuat deskripsi bug maupun nama operator;
- `run_pipeline` meneruskan spec asli ke Orchestrator;
- file spec yang hilang memicu error.

Bukti test ini bekerja: kalau dijalankan pada kode lama, test gagal dengan
`AssertionError: 'kondisi if dibalik' == 'I would like...'`.

### Seberapa besar efeknya?
Eksperimen terkontrol `scripts/leak_ablation.py`: 10 pasangan acak (seed 42),
masing-masing dijalankan dengan spec bocor dan spec asli.

| Kondisi | PASS | Panggilan AI baru* |
|---|---|---|
| Spec bocor (perilaku lama) | 10/10 | 3 |
| **Spec asli (perilaku sekarang)** | **10/10** | 3 |

\*Jawaban AI lainnya diambil dari replay cache run sebelumnya, tetapi **dinilai ulang
oleh Agent C yang sudah diperbaiki** (masalah #3), dan semuanya terverifikasi 0 mismatch.

Sampel: 4 `if_negate`, 3 `logic_invert`, 2 `cmp_flip`, 1 `posedge_to_negedge`,
termasuk FSM (Prob151, Prob155) dan jam digital (Prob141). Rinciannya ada di
`results/leak_ablation/summary.csv`.

**Kesimpulan:** pada sampel ini, bocoran **tidak mengubah hasil**. AI sudah cukup
terbantu oleh daftar baris curiga dari Agent A, jadi angka PASS sebelumnya bukan hasil
"menyontek". Perbaikan tetap wajib supaya klaim eksperimen sah. Sampel 10 pasangan
yang semuanya beres dalam 1 iterasi juga terlalu kecil untuk menyimpulkan bahwa
efek bocoran = 0 secara umum.

Uji ulang 3 pasangan E2E dari Minggu 6 (Prob010, Prob012, Prob028) dengan spec asli
juga tetap **3/3 PASS**, masing-masing 1 panggilan AI (`results/e2e_specfix/`).

---

## Masalah #2 — Akurasi Agent A diukur pada data yang dipakai menyusunnya

### Temuan
Skor aturan Agent A dikalibrasi dengan melihat `data/injected/` (docstring:
"62/62 if_negate, 63/106 case_value, 12/12 width_truncate"). Angka itu **persis**
isi dataset versi 460 pasangan, yaitu soal Prob001–Prob127. Lalu akurasi
dilaporkan pada data yang sama. Ini seperti membuat soal ujian dari kunci
jawaban yang sudah dilihat.

### Perbaikan
Kebetulan yang menguntungkan: soal **Prob128–Prob156 (272 pasangan) sempat
hilang** dari repo selama aturan disusun, sehingga belum pernah dilihat.

- `eval/localizer_eval.py` sekarang memecah hasil menjadi **dev**
  (Prob001–127, dipakai menyusun aturan) dan **heldout** (Prob128–156). Angka
  resmi = heldout.
- Ditambah **baseline acak** (peluang menebak benar kalau baris dipilih acak
  dari baris kode di modul). Tujuannya membuktikan Agent A lebih baik dari menebak.
- Ditambah varian **tanpa aturan khusus-operator**: aturan yang mencocokkan
  bentuk hasil satu operator mutasi (mis. `IFNEG` ↔ `if_negate`) dimatikan.
  Tujuannya mengukur seberapa besar akurasi bergantung pada pengetahuan
  tentang jenis bug.
- Aturan Agent A **dibekukan** (dicatat di docstring
  `src/agent_a_localizer.py`) supaya data heldout tidak "bocor" lewat tuning
  berikutnya.

### Hasil (`python eval/localizer_eval.py`)

| Konfigurasi | Data | Top-1 | Top-3 | MRR |
|---|---|---|---|---|
| Agent A | dev (465, dipakai menyusun) | 68,8% | 89,5% | 0,805 |
| **Agent A** | **heldout (272)** | **48,9%** | **71,7%** | **0,620** |
| Tanpa aturan khusus-operator | heldout | 9,6% | 29,8% | 0,243 |
| Tebak acak | heldout | 5,8% | 16,6% | 0,188 |

Cara membacanya:
1. **Angka jujur Agent A = Top-1 48,9%, Top-3 71,7%.** Turun ±20 poin dari
   angka dev, dan penurunan inilah yang tadinya tersembunyi.
2. Agent A tetap **±8× lebih baik dari menebak** (48,9% vs 5,8%). Target
   Top-3 55–70% tercapai.
3. Hampir semua kemampuan Agent A berasal dari aturan khusus-operator. Tanpa
   aturan itu, Top-1 tinggal 9,6%, hampir setara tebak acak. Artinya, **Agent A
   adalah detektor pola bug yang sudah dikenal**. Pada jenis bug baru, akurasinya
   diperkirakan mendekati acak.
4. Titik lemah pada heldout: `cmp_flip` (0/59 di Top-1) dan `op_swap` (0/25 di Top-1).

> Catatan untuk penguji: baseline acak di split dev (27%) lebih tinggi karena
> modul Prob001–127 rata-rata jauh lebih kecil (sedikit baris = mudah ditebak).
> Karena itu perbandingan selalu dilakukan **dalam split yang sama**.

---

## Masalah #3 — Agent C bisa menilai kode yang masih salah sebagai PASS

### Temuan
Ditemukan saat menjalankan eksperimen masalah #1: tiga pasangan berstatus
`baseline already passes`, artinya kode yang **pasti rusak** dinilai lolos.

Log simulasi Prob058 (modul dengan 3 output, hanya 1 yang rusak):

```
Hint: Output 'out_assign' has 219 mismatches. First mismatch occurred at time 5.
Hint: Output 'out_always_comb' has no mismatches.     <- Agent C membaca ini
Hint: Output 'out_always_ff' has no mismatches.
Mismatches: 219 in 219 samples                        <- jawaban sebenarnya
```

Aturan lama (`src/agent_c_validator.py`): *PASS kalau log memuat
"no mismatches"*. Ada juga cabang terakhir yang mengembalikan **PASS secara
default** kalau tidak ada tanda kegagalan sama sekali.

Akibatnya: pada modul multi-output, (a) bug bisa dianggap sudah beres
sebelum diperbaiki, dan (b) **perbaikan AI yang hanya membetulkan sebagian
output bisa dihitung sebagai berhasil.** Ini langsung menggelembungkan
tingkat keberhasilan.

### Perbaikan
- PASS **hanya** kalau baris ringkasan `Mismatches: 0 in N samples` ada dan
  N mismatch = 0. Aturan ini sama dengan yang dipakai `tools/build_dataset.py`
  saat membangun dataset, jadi hakim saat membangun data dan saat evaluasi
  sekarang konsisten.
- Kalau tidak ada baris ringkasan (testbench tidak selesai normal), hasilnya
  **FAIL** (`no-summary`), bukan PASS.

### Pengaman (test)
`tests/test_validator_verdict.py`: kode rusak Prob058 harus FAIL dengan 219
mismatch, dan kode benar harus PASS dengan 0 mismatch.

### Seberapa besar dampaknya?
`scripts/audit_validator.py` menyimulasikan **semua 737 kode rusak** dan menilai
log yang sama dengan aturan lama dan aturan baru. Karena semua kode ini
terbukti rusak, setiap PASS adalah PASS palsu.

| Aturan | Kode rusak dinilai PASS (PASS palsu) |
|---|---|
| Lama (`"no mismatches"` di log) | **221 dari 737 (30,0%)**, di 47 soal |
| **Baru** (`Mismatches: 0 in N`) | **0 dari 737** |

PASS palsu per operator (aturan lama): `logic_invert` 96, `cmp_flip` 35,
`op_swap` 34, `if_negate` 24, `case_value` 20, `width_truncate` 6,
`posedge_to_negedge` 4, `paren_drop` 2. Semuanya ada di soal dengan lebih dari
satu output, misalnya modul gerbang (Prob094 gatesv), FSM (Prob140 fsm_hdlc,
Prob155 lemmings4), dan jam digital (Prob141). Rinciannya ada di
`results/audit_validator.csv`.

**Artinya:** sebelum diperbaiki, **hampir sepertiga dataset tidak bisa dinilai
dengan benar.** Bug di soal-soal ini bisa langsung dianggap "sudah beres", atau
perbaikan AI yang hanya membetulkan sebagian output ikut dihitung berhasil.

**Apa yang tidak terdampak (sudah diperiksa):**
- `tools/build_dataset.py`, `tools/gate1.py`, dan `tools/oracle_check.py` sejak
  awal memakai aturan yang benar (`Mismatches: N in M`). Jadi **dataset 737
  pasangan tetap valid**: setiap bug di dalamnya memang terbukti gagal testbench.
- 3 hasil E2E Minggu 6 (Prob010, Prob012, Prob028) adalah modul satu output dan
  tidak termasuk 47 soal terdampak, jadi hasil itu tetap sah.
- Eksperimen masalah #1 sudah dijalankan ulang dengan Agent C yang baru.

---

## Status test

| | Sebelum | Sesudah |
|---|---|---|
| `python -m pytest tests -q` | 24 | **767 lulus** |
| `scripts/test_orchestrator.py` | lulus | lulus |
| `scripts/test_validator.py` | lulus | lulus |

---

## Yang masih terbuka (jujur)

1. Bug di dataset tetap **sintetis** dengan 12 jenis operator. Agent A sudah
   diuji pada soal yang belum dilihat, tetapi **jenis bug-nya tetap sama**.
   Pengujian pada jenis bug yang benar-benar baru belum dilakukan.
2. Eksperimen kebocoran hanya 10 pasangan, jadi belum cukup untuk kesimpulan
   statistik. Angka resmi tingkat perbaikan akan datang dari GATE 2 (30
   pasangan) dan fase 8–9 (40 + 40 pasangan).
3. Model gratis via CLI tidak deterministik, jadi hasil run ulang bisa sedikit berbeda.

---

## Reproduksi

```
python -m pytest tests -q                       # 767 test
python eval/localizer_eval.py                   # masalah #2
python scripts/audit_validator.py               # masalah #3 (±10 menit)
python scripts/leak_ablation.py --pairs 10 --seed 42   # masalah #1 (memanggil AI)
```
