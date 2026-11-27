> **Status (label 27 Nov 2026).** Diadopsi 25 Nov; F0–F6 selesai, F7 berjalan (status: `VERIFIX-FACTS.md` §7). Baris "Status: usulan" dan "Tenggat ±20 Des" di bawah sudah usang: timeline sekarang dua semester. `VeriFix-Project-Details.md` di bawah = `VeriFix-Project-Details(old).md`. Badan dokumen sengaja tidak diubah, karena dikutip per § oleh Rencana F1–F6 dan laporan.

# VeriFix — Blueprint v3

Status: usulan, belum dieksekusi. Ditulis 24 November 2026.
Menggantikan: `VeriFix-Project-Details.md` (draft v2, 5 Okt 2026) sebagai rencana.
Tidak menggantikan: `VERIFIX-FACTS.md`. Semua angka hasil tetap bersumber dari FACTS.

Dasar penulisan: 20 ringkasan paper di folder ini, FACTS per 10 Nov, kode
`src/agent_a_localizer.py` dan `src/agent_c_validator.py`, pemeriksaan tool di laptop
(24 Nov), dan empat sumber luar yang dicek ulang di web (daftar di bagian akhir).

Asumsi yang dipakai (koreksi kalau salah, lihat §11):
- Tenggat tetap ±20 Des 2026, jadi ada ±19 hari kerja teknis + 7 hari laporan.
- Tujuan akhirnya tetap seperti yang lu bilang: memperbaiki Verilog **skala besar**.
- Aset v1 (dataset 737 pasangan, 919 test, tb_guard, backend `http`, replay cache) dipakai ulang.

---

## 1. Ringkasan satu halaman

**Yang salah di rencana lama bukan arsitekturnya, tapi eksperimennya.** Tiga agen
(Cari → Perbaiki → Cek) tetap. Yang diganti: apa yang diukur, di data apa, dan dari
mana Agent A mendapat informasinya.

| | Blueprint v2 (lama) | Blueprint v3 (ini) |
|---|---|---|
| Pertanyaan riset | "Apakah Agent A membantu?" di modul ±20–30 baris | "Pada panjang modul berapa lokalisasi mulai menentukan, dan seberapa besar?" |
| Variabel utama | Ada/tidak ada Agent A | Mode lokalisasi × **panjang modul** (30 → 150 → 400 → 800 baris) |
| Agent A | Regex yang mengenali jejak 12 operator mutasi buatan sendiri | Berbasis **bukti simulasi**: output mana yang salah → telusur mundur ke baris penyebab |
| Urutan | A → B → C | **C → A → B → C** (A butuh hasil gagal dari C) |
| Agent B | Tulis ulang modul, dijaga batas +3 token | Edit terstruktur di dalam fragmen yang ditunjuk A |
| Agent C | Satu testbench = umpan balik sekaligus hakim | Tangga verifikasi: compile → simulasi → stimulus baru → ekuivalensi formal (hakim saja) |
| Pembanding | Hanya "tanpa Agent A" | + tulis ulang dari spec, + lokalisasi sempurna (batas atas) |
| Bug uji | 12 operator yang sama dengan yang dipakai merancang A | + operator baru yang dibuat setelah A dibekukan, + bug buatan orang lain |
| Skala | Dibuang ("trace program besar tidak berguna") | Jadi inti: benchmark panjang terkontrol + modul nyata |

**Langkah pertama yang paling penting:** sebelum membangun apa pun, jalankan
"eksperimen nol" (§7, fase F1). Biayanya ±150 panggilan AI dan memakai kode yang
hampir semuanya sudah ada. Hasilnya menentukan apakah seluruh sisa rencana layak
dikerjakan atau perlu dibelokkan.

---

## 2. Diagnosis rencana lama

Tujuh masalah, urut dari yang paling merusak kesimpulan.

**D1. Eksperimen utamanya kena efek plafon.** Fase 8 vs 9 membandingkan dengan/tanpa
Agent A pada modul VerilogEval. Data sendiri sudah menunjukkan modelnya hampir selalu
berhasil: GATE 2 29/30, nemotron 10/10. Kalau dua-duanya ±95%, selisihnya tidak akan
terukur dengan 40 pasangan. Pertanyaan risetnya mati sebelum dijalankan. ARSP
menunjukkan masalah "bug signal dilution" baru muncul di atas ±100 baris dan jadi
parah di atas 300 baris (Claude-3.7: 46,8% → 9,7%). VerilogEval rata-rata ±29 baris.

**D2. Agent A berputar pada dirinya sendiri.** Aturannya mengenali sidik jari mesin
suntik bug, bukan bug. Buktinya ada di kode: `IFNEG` dikalibrasi "62/62 bug
`if_negate`", `NEG_RHS` menangkap `logic_invert`. Buktinya ada di angka: tanpa aturan
khusus-operator, Top-1 9,6% (acak 5,8%); `cmp_flip` 0/59. Jadi 48,9% itu mengukur
"seberapa mirip bug uji dengan bug latih", bukan kemampuan melokalisasi.

**D3. Agent A tidak memakai informasi paling berharga yang tersedia.** Testbench sudah
bilang output mana yang salah dan kapan pertama kali salah. Agent A v1 tidak
membacanya sama sekali; ia hanya melihat teks kode. Semua alat lokalisasi yang serius
(CirFix, LocalV) berangkat dari sinyal yang gagal lalu menelusur ke penggeraknya.

**D4. Tidak ada pembanding yang bisa mematahkan klaim.** Dua yang wajib dan belum ada:
(a) *tulis ulang dari spec tanpa melihat kode rusak* — soal VerilogEval berasal dari
HDLBits yang solusinya tersebar di internet (model lu sendiri tertangkap mencarinya,
FACTS §6d), jadi "berhasil memperbaiki" bisa saja "ingat jawabannya"; (b) *lokalisasi
sempurna* — memberi B baris bug yang benar. Kalau (b) pun tidak lebih baik dari tanpa
lokalisasi, tidak ada localizer yang bisa menolong, dan itu ketahuan dengan murah.

**D5. Hakim dan pelatihnya sama.** Testbench yang memberi umpan balik ke B juga yang
memutuskan PASS. Patch yang "lolos tapi salah" tidak bisa terdeteksi. AutoVeriFix
mengukur 22–31% lolos-palsu pada testbench yang kurang lengkap; lu sendiri menemukan
Prob053 dan dua trik penetralan (Prob144, Prob069).

**D6. Guard dikalibrasi ke kunci jawaban.** Batas "+3 token per baris" dipilih karena
"kunci jawaban maks +2". Itu hanya benar untuk mutasi satu-token. Bug yang perbaikannya
butuh menambah satu statement (assignment hilang, cabang hilang) mustahil diperbaiki.

**D7. Sebagian dasar literaturnya goyah.**
- "HDL-FixBench (57 bug, terbaik 40,3%)" jadi pembenaran utama §9 dan target 30–50%.
  Paper itu **tidak ada di folder paper** dan tidak gw temukan saat dicari (24 Nov).
  Yang terverifikasi ada: HWE-Bench (417 tugas dari 6 repo, terbaik 70,7%, butuh
  Docker) dan HWFixBench. Jangan kutip HDL-FixBench sampai PDF-nya ada di tangan.
- "Pelajaran 1: model kecil khusus-Verilog menang telak" bertentangan dengan tabelnya
  sendiri: GLM-4.7 67–77% di atas CodeV-R1 50–58%. Tabel itu juga mengukur
  spec-ke-RTL, bukan perbaikan.
- Target "30–50% berhasil" dibandingkan dengan bug nyata tingkat repositori. Tidak
  sebanding dengan mutasi satu token di modul 20 baris.

Yang **sudah benar** dan dipertahankan: simulator sebagai penentu, kunci hash,
split dev/heldout, replay cache, audit kebocoran, kebiasaan menjalankan ulang angka.
Disiplin validitas di FACTS itu aset terbesar proyek ini.

---

## 3. Tesis dan pertanyaan riset

**Tesis.** Perbaikan Verilog oleh LLM gagal di modul panjang bukan karena modelnya
tidak bisa memperbaiki, tapi karena tidak tahu harus melihat ke mana. Lokalisasi yang
diturunkan dari bukti simulasi mengembalikan kemampuan itu, dan manfaatnya membesar
seiring panjang modul.

| # | Pertanyaan | Prediksi yang bisa salah |
|---|---|---|
| RQ1 | Bagaimana tingkat perbaikan berubah terhadap panjang modul, dengan dan tanpa lokalisasi? | Tanpa lokalisasi turun tajam setelah ±300 baris; dengan lokalisasi turun jauh lebih landai. Selisihnya ≥15 poin di tier 400 baris |
| RQ2 | Seberapa akurat lokalisasi berbasis bukti dibanding aturan regex, terutama pada jenis bug yang belum pernah dilihat? | Pada operator lama, regex bisa menang. Pada operator baru, regex jatuh ke dekat acak, berbasis-bukti tidak |
| RQ3 | Berapa persen "PASS testbench" yang ternyata bukan perbaikan benar? | >0 dan terukur; lebih tinggi pada kondisi tanpa lokalisasi (patch lebih besar) |
| RQ4 | Berapa biaya per bug yang benar-benar diperbaiki (panggilan, token, detik)? | Lokalisasi menurunkan token masukan ≥50% di tier panjang (LocalV melaporkan 60–70%) |

Hasil negatif tetap hasil. Kalau prediksi RQ1 salah (model tetap kuat di 800 baris
tanpa lokalisasi), itu temuan yang sah dan laporannya bergeser ke RQ3–RQ4. Karena
itu RQ1 diuji paling awal dan paling murah (F1).

---

## 4. Arsitektur v3

```
                       ┌───────────────────────────────────────────────┐
 modul rusak + spec    │ ORCHESTRATOR (anggaran, tangga eskalasi, log)  │
 + testbench ─────────►│                                               │
                       │  1. AGENT C  simulasi awal ──► PAKET BUKTI     │
                       │        (output mana salah, kapan, nilai ±4 siklus)
                       │  2. AGENT A  bukti + struktur kode ──► FRAGMEN │
                       │        (peringkat fragmen + alasan)            │
                       │  3. AGENT B  spec lokal + fragmen + bukti ──► EDIT
                       │        (cari-ganti di dalam fragmen saja)      │
                       │  4. AGENT C  tangga verifikasi ──► skor        │
                       │        lulus → selesai │ gagal → bukti baru → 2/3
                       └───────────────────────────────────────────────┘
        HAKIM AKHIR (di luar loop, tidak pernah jadi umpan balik):
        stimulus acak baru + ekuivalensi formal terhadap kode benar
```

Tiga kontrak data (JSON, disimpan per percobaan) menggantikan operan teks bebas:
`evidence.json` (C→A,B), `regions.json` (A→B), `edit.json` (B→C).

### 4.1 Agent C — Validator bertingkat

Sudah ada: compile, simulasi, verdict `Mismatches: 0 in N`, timeout, VCD.

Tambahan:

1. **Paket bukti.** Dari VCD yang sudah dihasilkan testbench (berisi input, `*_ref`,
   `*_dut`): daftar output yang salah + jumlah + waktu pertama; tabel maksimal 8 baris
   di sekitar divergensi pertama berisi input, nilai harapan, nilai aktual. Menutup
   keterbatasan FACTS §9 no. 5. AutoChip menemukan model lemah tidak bisa menghubungkan
   log mentah ke lokasi bug, jadi buktinya harus sudah dicerna.
2. **Sinyal internal DUT** pada saat divergensi, hanya untuk sinyal di kerucut output
   yang gagal. Testbench terkunci tidak boleh disentuh: tambahkan berkas terpisah
   berisi modul kecil dengan `initial $dumpvars(0, <path DUT>)`. *Perlu dicoba dulu di
   Icarus;* kalau tidak jalan, butir ini dilewati.
   **Larangan:** sinyal internal modul referensi tidak boleh pernah masuk bukti.
3. **Skor bergradasi** untuk memeringkat kandidat (skema AutoChip): tidak ada modul
   −2, gagal compile −1, selain itu `1 − mismatch/sampel`.
4. **Hakim akhir, dua lapis, hanya untuk evaluasi:**
   - *Stimulus baru:* testbench diferensial buatan generator (§5.2) dengan seed yang
     tidak pernah dipakai selama perbaikan.
   - *Ekuivalensi formal* (Yosys) kandidat vs kode benar: `SETARA` / `BEDA` / `TAK-TAHU`.
     Jumlah `TAK-TAHU` selalu dilaporkan. Catatan dari studi RTLRepairBench (Okt 2026):
     hampir semua selisih simulasi-vs-formal berasal dari perlakuan reset dan siklus
     pertama, jadi aturan reset/siklus-awal ditulis eksplisit dan dilaporkan.

   Istilah laporan: **lolos** = PASS testbench; **benar** = lolos + stimulus baru +
   tidak `BEDA`. Selisih keduanya = lolos-palsu (RQ3).

### 4.2 Agent A — Localizer berbasis bukti

Keluaran berubah dari "10 baris" menjadi **peringkat fragmen**: satu `assign`, satu blok
`always`, atau satu kelompok lengan `case`, dengan rentang baris dan alasan satu
kalimat. Dasarnya ARSP: 97,9% bug berada dalam satu fragmen semantik (median 34 baris).

Empat sumber skor, digabung dengan bobot tetap yang disetel **hanya** di split dev:

| Lapis | Isi | Butuh |
|---|---|---|
| A1 Kerucut | Graf "sinyal ← statement yang menggerakkannya ← sinyal yang dibaca (termasuk kondisi if/case)". Telusur mundur dari tiap output. Skor Ochiai: tinggi kalau statement ada di kerucut output yang gagal dan tidak ada di kerucut output yang lolos | Paket bukti + graf |
| A2 Jarak | Makin dekat ke output yang gagal (jumlah lompatan di graf), makin tinggi | Graf |
| A3 Waktu (opsional) | Statement yang sinyal targetnya berubah dalam beberapa siklus sebelum divergensi pertama | Sinyal internal (4.1 butir 2) |
| A4 Lint | Hanya aturan yang memang kesalahan desain umum: blocking di blok ber-clock, nonblocking di kombinasional, sensitivitas tidak lengkap, lebar tidak cocok, label case ganda | Kode v1 |

Aturan v1 yang berupa sidik jari mutasi (`IFNEG`, `NEG_RHS`, `CMP`, dan semua aturan
generik) **dikeluarkan** dari A v3. Agent A v1 utuh tetap disimpan sebagai kondisi
pembanding `statis`.

Cara membangun graf, pilih lewat uji 2 jam (mana yang menutup ≥95% dari 156 modul
referensi): (a) Yosys `read_verilog -sv; proc; write_json`, tiap sel membawa atribut
`src` berisi nomor baris; (b) tokenizer sendiri di atas pelacak `begin/end` yang sudah
ada. `pyverilog` tidak disarankan karena tidak mendukung sintaks SystemVerilog.

Varian `hibrida` (opsional, +1 panggilan): kerucut memangkas kandidat, lalu LLM
memeringkat fragmen di dalamnya dengan melihat bukti. Ini pola dua tahap ARSP
(partisi → perbaiki) tanpa fine-tuning.

**Ekspektasi yang jujur:** pada modul satu-output, kerucutnya mencakup seluruh modul,
jadi A1 tidak membedakan apa-apa. Top-1 A v3 pada operator lama di tier pendek **bisa
lebih rendah** dari 48,9% milik v1. Itu bukan kemunduran: v1 unggul karena mengenali
soalnya. Klaim A v3 ada di operator baru dan di tier panjang.

### 4.3 Agent B — Fixer

1. **Format keluaran: edit cari-ganti**, bukan modul utuh. Menulis ulang 800 baris itu
   mahal, rawan terpotong, dan mengundang perubahan tak diminta. Semua kondisi
   eksperimen memakai format yang sama supaya yang dibandingkan hanya informasinya.
2. **Konteks menurut "information locality" (LocalV):** fragmen yang boleh diedit
   (lengkap), kerangka modul (port, deklarasi, fragmen tetangga di kerucut), paragraf
   spec yang relevan, paket bukti, ringkasan percobaan yang ditolak (umpan balik
   ringkas terbukti setara riwayat penuh di AutoChip). Untuk tier pendek, seluruh
   modul tetap ikut sebagai konteks baca-saja, seperti ARSP.
3. **Guard v2:** edit hanya boleh mengenai fragmen yang diizinkan (dijamin oleh format,
   bukan diperiksa belakangan); maksimal 5 baris berubah per percobaan; menambah
   statement **boleh**. Selisih token tetap dicatat sebagai metrik, bukan gerbang.
   Trik penetralan tidak lagi dikejar dengan aturan sintaks; ditangkap oleh hakim
   akhir dan metrik "patch menyentuh baris bug".
4. **Backend:** hanya `http` tanpa tool. Jalur `cli` dan `cli_sandbox` tidak dipakai
   untuk angka resmi apa pun.

### 4.4 Orchestrator

Tangga eskalasi eksplisit, tiap anak tangga dicatat di `pass_stage`:

1. fragmen peringkat 1 → 2. tiga fragmen teratas → 3. seluruh kerucut → 4. seluruh modul.

Kandidat terbaik dipilih dengan skor bergradasi (sudah ada sebagai rollback). Batas
keras tetap: panggilan, detik, iterasi. Tangga model murah → kuat (AutoChip, C2HLSC)
ditunda ke Horizon 2 kecuali kuota longgar.

---

## 5. Benchmark v3

### 5.1 Empat tier

| Tier | Isi | Panjang | Peran | Status |
|---|---|---|---|---|
| **S** | 737 pasangan VerilogEval yang ada | ±10–60 baris | Kontinuitas dengan v1, uji kewarasan | Ada |
| **X** | Modul rakitan: logika rusak dari Tier S ditanam di antara logika benar dari soal lain, dalam satu modul datar | ±150 / ±400 / ±800 | **Eksperimen utama.** Bug sama persis, hanya panjang konteks yang berubah | Dibangun (F1) |
| **O** | Operator mutasi baru, dibuat setelah A v3 dibekukan | S dan X | Uji generalisasi jenis bug (RQ2) | Dibangun (F5) |
| **R** | Bug yang bukan buatan injector sendiri: CirFix (32 skenario, ditanam ahli hardware) atau cadangannya RTLLM v2 | Puluhan s.d. ribuan baris | Validitas eksternal | Uji kelayakan 4 jam (F5) |

Catatan: folder `Dataset/_unused/` (picorv32, verilog-axis, dst.) sudah tidak ada di
repo per 24 Nov, jadi tidak direncanakan.

### 5.2 Tier X: cara merakit

Alat baru `tools/stitch.py` + `tools/gen_diff_tb.py`.

1. Ambil satu pasangan target (kode rusak + kode benar) dan K modul referensi dari soal
   lain sebagai pengisi. K dipilih supaya total baris mendekati target tier.
2. Ganti nama semua identifier tiap sub-modul dengan awalan unik (`u07_...`), gabungkan
   isinya ke satu modul `BigTop` dengan port = gabungan semua port. Bangun `BigRef`
   dengan cara yang sama dari versi benar.
3. Urutan fragmen diacak dengan seed tetap. Statement konkuren Verilog tidak bergantung
   urutan, jadi fungsinya tidak berubah.
4. Testbench diferensial dibangkitkan otomatis: `BigRef` vs `BigTop`, stimulus acak
   ber-seed, urutan reset eksplisit, pembanding per output, keluaran dalam format yang
   sama dengan VerilogEval (`Hint: Output ...` dan `Mismatches: N in M samples`) supaya
   Agent C tidak perlu diubah.
5. Spec = gabungan `_prompt.txt` tiap sub-modul dengan pemetaan nama port.
6. Varian `X-rangkai` (opsional): sebagian input pengisi diambil dari output sub-modul
   lain, sehingga kerucut saling tumpang-tindih dan satu bug merambat ke beberapa
   output. Ini lebih mirip desain nyata.

Empat pemeriksaan wajib sebelum sebuah pasangan X masuk dataset:
(i) benar-vs-benar 0 mismatch pada ≥3 seed; (ii) rusak-vs-benar gagal; (iii) setelah
fragmen target diganti versi benar, 0 mismatch; (iv) di varian tanpa rangkai, hanya
output milik target yang mismatch. Pasangan yang gagal salah satu dibuang dan dihitung.

Kelemahan yang harus ditulis di laporan: modul rakitan itu sintetis; fungsi-fungsinya
tidak berinteraksi seperti IP sungguhan; stimulus acak hanya membunuh bug yang mudah
terpicu. Karena itu ada Tier R dan varian `X-rangkai`.

### 5.3 Tier O: operator baru

Minimal enam, dipilih dari taksonomi ARSP (operator, nilai numerik, kata kunci, nama
variabel, edge) dan jenis yang menuntut penambahan kode:

`var_swap` (sinyal salah, lebar sama) · `const_off_by_one` · `branch_swap` (lengan
if/ternary tertukar) · `assign_drop` (satu assignment atau cabang dihapus) ·
`reset_value` (nilai/polaritas reset) · `bit_index_shift` · `state_target_swap`
(tujuan transisi FSM).

Aturan: ditulis dan dijalankan **setelah** A v3 dibekukan (commit hash dicatat), oleh
sesi yang tidak mengubah A. Validasi sama seperti operator lama (harus gagal di
testbench).

### 5.4 Split

- Pengembangan A/B/C v3: **hanya** Prob001–127 dan Tier X yang targetnya dari soal itu.
- Uji: Prob128–156 (S dan X), seluruh Tier O, seluruh Tier R.
- Pengakuan: angka agregat heldout v1 sudah pernah dilihat (per-operator), dan
  blueprint ini dirancang dengan mengetahuinya. Risiko kecil karena A v3 tidak punya
  aturan per-operator, tapi harus ditulis di keterbatasan. Uji yang benar-benar bersih
  adalah Tier O dan Tier R.
- Split heldout bukan acak (29 soal terakhir, cenderung FSM dan lebih sulit). Laporkan
  apa adanya, jangan dirata-rata dengan dev.

---

## 6. Desain eksperimen

### 6.1 Kondisi

Model, format edit, anggaran, dan paket bukti sama di semua kondisi. Yang berbeda
hanya informasi lokasi.

| Kode | Kondisi | Yang diterima Agent B | Menjawab |
|---|---|---|---|
| K0 `regen` | Tulis ulang dari spec | Spec saja, tanpa kode rusak | Apakah ini perbaikan atau hafalan? (D4) |
| K1 `tanpa-lok` | Tanpa lokalisasi | Seluruh modul boleh diedit | Garis dasar; setara AutoChip |
| K2 `statis` | Agent A v1 | 10 baris hasil regex | Kontinuitas dengan v1 |
| K3 `bukti` | Agent A v3 | Fragmen hasil kerucut | Usulan utama |
| K4 `orakel` | Lokalisasi sempurna | Fragmen yang memuat baris bug | Batas atas manfaat lokalisasi |
| K5 `hibrida` | Kerucut + LLM (opsional) | Fragmen hasil peringkat LLM | Varian terkuat |

### 6.2 Metrik (ditetapkan sebelum run, tidak boleh diganti sesudahnya)

- **Utama:** persentase **benar** (definisi §4.1) dalam anggaran, per kondisi × tier.
- Lolos pada percobaan pertama; lolos-palsu = lolos − benar.
- Lokalisasi: Top-1/Top-3 tingkat fragmen dan baris, MRR, rasio pemangkasan (baris
  boleh-edit ÷ total baris).
- Mutu patch: jumlah baris berubah, menyentuh baris bug atau tidak.
- Biaya: panggilan, token masuk/keluar (backend `http` mengembalikan usage), detik.
- Kegagalan infrastruktur (429, timeout layanan, jawaban terpotong) dihitung terpisah
  dan boleh diulang; kegagalan model tidak boleh diulang.

### 6.3 Statistik

- Desain berpasangan: pasangan bug yang sama dijalankan di semua kondisi. Uji McNemar
  untuk tiap perbandingan terhadap K1, selang kepercayaan Wilson untuk tiap proporsi.
- Maksimal 2 pasangan per soal; bootstrap dengan soal sebagai klaster.
- Satu run per pasangan sebagai angka utama; 3 pengulangan pada 15 pasangan untuk
  mengukur variasi model (temperature tidak selalu bisa dipaksa 0).
- Perbandingan yang direncanakan hanya tiga: K3 vs K1, K4 vs K1, K3 vs K2. Sisanya
  dilabeli eksploratif.

### 6.4 Anggaran panggilan AI

| Paket | Isi | Run | ±Panggilan |
|---|---|---|---|
| Eksperimen nol (F1) | K0, K1, K4 × {S, X400} × 20 pasangan dev | 120 | 150–200 |
| **Inti** | K1, K3, K4 × {S, X150, X400} × 40 heldout | 360 | 550–650 |
| Lengkap | + K0, K2 pada tiga tier; + X800 untuk K1, K3, K4 | +360 | +550–650 |
| Tier O | K1, K2, K3 × {S, X400} × 30 | 180 | 280–320 |
| Tier R | K1, K3 × skenario yang jalan | ≤64 | ≤150 |
| Variasi | 15 pasangan × 3 ulangan × K1, K3 | 90 | 150 |

Dengan 50 permintaan/hari, paket Inti saja butuh ±12 hari: tidak muat. Dengan
1.000/hari (OpenRouter setelah isi saldo minimal sekali, menurut catatan di blueprint
lama; model gratis tetap tidak memotong saldo), semuanya selesai dalam 2–3 hari. Ini
keputusan nomor 1 di §11.

---

## 7. Rencana kerja

Tiap fase punya syarat selesai yang bisa dicek dengan perintah. Fase tidak dianggap
selesai karena kodenya ada; selesai kalau syaratnya terpenuhi dan dicatat di FACTS.

### F0 — Persiapan (½ hari)

- Arsipkan hasil v1: `results/` lama diberi label `v1-arsip`, tidak dicampur.
- Pasang Yosys: `pacman -S --needed mingw-w64-ucrt-x86_64-yosys`. Gagal dalam 1 jam →
  coba OSS CAD Suite. Tetap gagal → ekuivalensi formal dicoret, hakim akhir hanya
  stimulus baru, dan itu ditulis di keterbatasan.
- Kunci backend ke `http`; test yang gagal kalau angka resmi dihasilkan lewat `cli`.
- Putuskan model dan kuota (§11).

Selesai kalau: `yosys -V` jalan atau pencoretan dicatat; 919 test tetap lulus.

### F1 — Eksperimen nol (2–3 hari) ← paling penting

- Bangun `stitch.py` dan `gen_diff_tb.py` (§5.2), cukup untuk tier X400.
- Tambah mode `--oracle-loc` (isi daftar curiga dari `bug_line`; kode v1 sudah
  mendukung daftar baris) dan `--regen` (spec saja).
- Jalankan K0, K1, K4 pada 20 pasangan **dev** di S dan X400.

Selesai kalau: empat pemeriksaan §5.2 lulus untuk ≥40 pasangan X400; tabel 3×2 terisi.

**Gerbang H (keputusan arah):**

| Hasil | Arti | Tindakan |
|---|---|---|
| X400: K4 − K1 ≥ 15 poin | Lokalisasi punya ruang | Lanjut rencana penuh |
| X400: K4 ≈ K1, keduanya tinggi | Model ini tidak terdilusi di 400 baris | Coba X800 dan/atau model lebih lemah (20 pasangan). Kalau tetap sama: belok, RQ3–RQ4 jadi inti, RQ1 dilaporkan sebagai hasil negatif |
| X400: K4 ≈ K1, keduanya rendah | Masalahnya bukan lokasi (format edit, spec, atau model) | Perbaiki B dulu, ulangi F1 |
| S: K0 ≥ K1 | Tier S bisa diselesaikan tanpa melihat kode rusak | Tier S turun jadi uji kewarasan; tulis sebagai temuan |

### F2 — Agent C v3 (2 hari)

Paket bukti, sinyal internal DUT (kalau lolos uji coba), skor bergradasi, hakim akhir.

Selesai kalau: 737/737 pasangan lama menghasilkan `evidence.json` yang sah; kode benar
vs kode benar = `SETARA` atau `TAK-TAHU` untuk 156 soal (0 `BEDA`); 737 kode rusak
tidak ada yang `SETARA` (yang `SETARA` diperiksa satu per satu: itu bug di alat atau
temuan); test yang memastikan nama sinyal internal referensi tidak pernah muncul di
bukti.

### F3 — Agent A v3 (3–4 hari)

Graf ketergantungan → kerucut → Ochiai → gabungan → fragmen. Setel bobot di dev.
Bekukan (commit hash ke FACTS). Baru setelah itu jalankan di heldout, **satu kali**.

Selesai kalau: graf terbentuk untuk ≥95% modul; laporan per tier berisi Top-k fragmen,
MRR, rasio pemangkasan untuk v1, v3, dan acak; ada tabel "v3 tanpa lapis X" untuk tiap
lapis.

### F4 — Agent B v3 + Orchestrator (2–3 hari, bisa paralel dengan F3)

Format edit, konteks lokal, guard v2, tangga eskalasi.

Selesai kalau: 737/737 kunci jawaban bisa dinyatakan sebagai edit yang lolos guard v2;
jawaban model yang tidak bisa di-parse atau menyentuh luar fragmen ditolak dengan
alasan tercatat; replay dari cache menghasilkan hasil identik.

### F5 — Pembekuan benchmark (2 hari)

Operator Tier O; manifest pasangan per tier dengan seed, di-commit **sebelum** run;
uji kelayakan Tier R dibatasi 4 jam (CirFix: minimal 10 skenario yang kode benarnya
lulus dan kode rusaknya gagal di Icarus; kalau tidak tercapai → RTLLM v2; kalau itu pun
tidak → Tier R dicoret dan ditulis).

### F6 — Eksperimen utama (3–4 hari)

Paket Inti dulu sampai tuntas, baru paket lain menurut urutan §6.4. Laporan dibuat
oleh skrip dari berkas hasil, bukan disalin tangan.

### F7 — Laporan dan demo (7 hari)

Grafik utama: tingkat **benar** terhadap panjang modul, satu garis per kondisi.
Itulah "kurva dilusi" dan seluruh laporan dibangun di sekitarnya.

### Urutan potong kalau telat (dari yang pertama dibuang)

1. Lapis A3 dan varian `hibrida` → 2. Tier X800 → 3. Varian `X-rangkai` → 4. Tier R →
5. K2 `statis` di tier X → 6. Ekuivalensi formal (sisakan stimulus baru) →
7. Jumlah pasangan 40 → 30.

### Tidak boleh dipotong

F1 dan Gerbang H · kondisi K4 `orakel` · kondisi K0 `regen` minimal di Tier S ·
setidaknya dua tier panjang · Tier O minimal 3 operator · hakim stimulus baru.

---

## 8. Aturan validitas

1. Heldout, Tier O, dan Tier R tidak dijalankan sebelum A/B/C dibekukan. Sesudah
   dijalankan, perubahan apa pun pada A/B/C membatalkan angkanya.
2. Manifest pasangan dan seed di-commit sebelum run pertama.
3. Kunci jawaban (`fixed`, `bug_line`, `operator`, `description`, berkas `_ref`) tidak
   boleh bisa mencapai prompt. Dijaga dengan test, bukan dengan niat. Pengecualian
   tunggal dan eksplisit: `bug_line` di kondisi K4.
4. Hakim akhir tidak pernah menjadi umpan balik.
5. Semua masukan dan keluaran model disimpan; model, penyedia, tanggal dicatat.
6. Semua run dilaporkan, termasuk yang gagal. Tidak ada angka di laporan tanpa
   perintah yang mereproduksinya.
7. Setiap kutipan paper di laporan dicek ke PDF aslinya. Angka dari ringkasan AI
   (termasuk dokumen ini) bukan sumber.

---

## 9. Peta paper → keputusan

| Kelompok | Paper | Yang diambil | Dipakai di |
|---|---|---|---|
| **Inti** | ARSP | Dilusi sinyal bug; 97,9% bug dalam satu fragmen; perbaiki fragmen dengan konteks global; tabel skala sebagai pembanding langsung | Tesis, A (fragmen), B, Tier X |
| | LocalV | Information locality; telusur AST dari sinyal gagal ke penggerak; edit bernomor baris; hemat token 60–70% | A1, B (konteks), RQ4 |
| | AutoChip | Skor bergradasi; umpan balik ringkas = riwayat penuh; model lemah butuh bukti tercerna; tangga model | C, B, K1 |
| | AutoVeriFix | Lolos-palsu 22–31% tanpa cakupan; model referensi Python sebagai orakel | RQ3, Horizon 2 |
| | VeriRAG | Ekuivalensi logika sebagai syarat sukses akhir; netlist JSON Yosys | Hakim akhir, graf A |
| **Pendukung** | LLM4SecHW | Menambang pasangan bug-fix dari riwayat commit | Horizon 2 (bug nyata) |
| | VFlow, REvolution | Alur "banyak kandidat → uji → perbaiki terarah"; kandidat gagal dan berhasil diperlakukan berbeda | Orchestrator (sebatas pemeringkatan) |
| | VeriOpt | Pemisahan peran dengan daftar periksa | Tidak diadopsi: menambah panggilan tanpa bukti |
| | HiVeGen, RTLRepoCoder | Hierarki dan konteks lintas-berkas | Horizon 2 (multi-modul) |
| | HLS-Eval | Metrik bertingkat; kolam kerja paralel terpisah untuk LLM dan simulasi | Tangga C, skrip eksperimen |
| | C2HLSC | Dekomposisi dari bawah; ganti ke model kuat setelah gagal berulang | Horizon 2 |
| **Di luar cakupan** | EARL, VeriReason, VeriPrefer, ChipSeek-R1, DeepRTL, QiMeng, SAGE-HLS | Semuanya soal melatih model. Dua catatan berguna: token penentu ada di `always/if/case/assign` (EARL) → sasaran operator mutasi; keyakinan model tidak berkorelasi dengan kebenaran fungsi (VeriPrefer) → jangan pernah pakai "model yakin" sebagai verdict | Tier O, prinsip C |

Yang **belum ada di folder** dan perlu diambil sebelum menulis laporan: CirFix
(ASPLOS 2022), RTL-Repair (ASPLOS 2024), HWE-Bench (arXiv 2604.14709), "What Do RTL
Repair Benchmarks Actually Measure?" (arXiv 2610.28595), dan pembanding yang disebut
ARSP: Strider, MEIC, VeriDebug.

---

## 10. Risiko

| Risiko | Tanda | Mitigasi |
|---|---|---|
| Hipotesis utama salah | Gerbang H: K4 ≈ K1 | Sudah direncanakan: belok ke RQ3–RQ4, hasil negatif dilaporkan |
| Kuota tidak cukup | <200 panggilan/hari | Keputusan §11 no. 1; kalau tetap 50/hari: hanya paket Inti dengan 30 pasangan dan 2 tier |
| Model gratis hilang atau berubah | Hasil berubah antar-hari | Cache penuh; satu model untuk satu paket; tanggal dicatat |
| Jawaban terpotong di modul panjang | `finish_reason=length` | Format edit (keluaran pendek); dicatat sebagai kegagalan infrastruktur |
| Yosys tidak bisa membaca sebagian soal | Banyak `TAK-TAHU` | Dilaporkan sebagai cakupan orakel; stimulus baru tetap jalan |
| Perakit Tier X menghasilkan modul yang tidak sah | Pemeriksaan §5.2 gagal | Pasangan dibuang dan dihitung; jangan ditambal manual |
| Stimulus acak tidak memicu bug sekuensial | Tier X didominasi kombinasional | Laporkan komposisi; batasi porsi per jenis soal saat memilih pasangan |
| A v3 kalah dari v1 di tier pendek | Top-1 < 48,9% | Sudah diperkirakan (§4.2); bukan alasan memasukkan lagi aturan sidik jari |
| Waktu habis | F3 belum beku per 7 Des | Urutan potong §7 |
| CirFix tidak jalan di Icarus | Uji 4 jam gagal | RTLLM v2, lalu coret |

---

## 11. Keputusan yang perlu lu ambil

1. **Kuota.** Isi saldo OpenRouter sekali supaya batas model gratis naik ke 1.000/hari,
   atau tetap 50/hari dengan rencana yang jauh lebih kecil. Rekomendasi: isi. Cek dulu
   aturan terbarunya; angka 50/1.000 berasal dari catatan Oktober.
2. **Model utama.** Rekomendasi: satu model yang kuat dan stabil sebagai utama
   (kandidat dari uji 10 Nov: `nemotron-3-ultra`, 10/10 di dev), satu yang lebih lemah
   sebagai sekunder kalau Gerbang H menunjukkan plafon. DGX tidak ditunggu.
3. **Tenggat.** Konfirmasi 20 Des ke dosen pembimbing. Kalau lebih longgar, yang
   ditambah pertama: Tier R dan varian `hibrida`.
4. **Ke dosen pembimbing:** perubahan pertanyaan riset (dari "A membantu?" ke "kurva
   dilusi") sebaiknya disampaikan sebelum F1 selesai, bukan sesudahnya.

---

## 12. Horizon 2 (kalau proyek berlanjut setelah Desember)

- **Tanpa kode benar sebagai acuan:** orakel dari model referensi Python yang
  dibangkitkan dari spec, dengan umpan balik cakupan (AutoVeriFix).
- **Multi-modul dan multi-berkas:** graf ketergantungan lintas modul, pengambilan
  konteks lintas berkas (RTLRepoCoder, HiVeGen). HWE-Bench menyebut tiga sumber gagal
  di skala repositori: lokalisasi, penalaran semantik hardware, koordinasi antar-berkas.
- **Bug nyata:** menambang commit perbaikan (LLM4SecHW); subset Verilator dari
  HWE-Bench (172 tugas, butuh Docker/Linux, cocok untuk DGX).
- **Memori perbaikan:** pustaka pasangan bug-fix terverifikasi yang dicari berdasarkan
  kemiripan struktur (VeriRAG).
- **Data untuk fine-tuning:** tiap percobaan sudah menghasilkan pasangan "patch lebih
  baik / lebih buruk" berlabel simulator. Itu bahan DPO ala VeriPrefer, gratis sebagai
  hasil samping.

---

## Sumber yang dicek di luar folder (24 Nov 2026)

- CirFix: 32 skenario dari 11 proyek, ditanam tiga ahli hardware; 21/32 lolos, 16/32
  benar menurut paper aslinya; evaluasi asli memakai VCS. Repo: `github.com/hammad-a/verilog_repair`.
- RTL-Repair: 16 perbaikan benar, median 0,70 detik; mencantumkan CirFix dengan 10
  benar (setelan berbeda dari paper CirFix). Repo: `github.com/ekiwi/rtl-repair`.
- HWE-Bench (arXiv 2604.14709): 417 tugas, 6 repo, terbaik 70,7%; Verilator/VCS, Docker.
- "What Do RTL Repair Benchmarks Actually Measure?" (arXiv 2610.28595): menyarankan
  pisahkan bug sintaks dari perilaku, laporkan semantik reset/siklus pertama, sertakan
  pembanding spec-saja, laporkan cakupan orakel.
- HDL-FixBench: **tidak ditemukan.**

Semua angka di bagian ini berasal dari hasil pencarian dan ringkasan otomatis. Cek ke
PDF sebelum dikutip.
