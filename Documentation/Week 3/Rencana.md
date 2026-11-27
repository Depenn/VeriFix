> **ARSIP v1 (label 27 Nov 2026).** Dokumen fase v1 (Okt–Nov 2026), disimpan sebagai riwayat, bukan acuan. Scope, angka, dan status yang berlaku ada di `VERIFIX-FACTS.md`; rencana aktif di `VeriFix-Project-Details(new).md` (Blueprint v3).
>
> Agent A di sini direncanakan memakai AST `pyverilog`; kode sebenarnya memakai regex + pelacakan blok `begin/end`, tanpa pyverilog (FACTS §6).
>
> `RENCANA.md` / `VeriFix-Project-Details.md` yang disebut di sini sekarang bernama `VeriFix-Project-Details(old).md` (blueprint v2, arsip).

# Week 3 - Rencana

**Periode**: Minggu 3 (8 jam per rencana timeline)
**Status**: Sebelum Pelaksanaan
**Tanggal Perencanaan**: 7 Oktober 2026

## Tujuan

Membangun **Agent A – The Localizer** berbasis aturan (rule-based) menggunakan AST `pyverilog`, untuk menghasilkan daftar baris/sinyal yang dicurigai (suspects) terurut berdasarkan tingkat kecurigaan. Tujuannya adalah mengarahkan Agent B agar perbaikan bersifat **surgical** (hanya mengubah baris yang relevan), sesuai prinsip "cari dulu, baru perbaiki".

## Latar Belakang

Berdasarkan hasil Minggu 2, dataset sudah siap: **737 pasangan bug/fix tervalidasi, 156/156 soal** dengan ground truth `bug_line` yang jelas (format nama file `__L{line}` dan isi JSON). Hal ini memudahkan evaluasi akurasi lokalisasi secara objektif.

Arsitektur final (RENCANA.md §4): Agent A mengirim suspected line numbers ke Agent B. Agent A dirancang **tanpa AI** (hanya analisis statis AST) untuk menjaga biaya rendah dan supaya fokus pada pola bug yang teramati.

## Scope Kerja

- Eksplorasi pola bug pada subset pasangan tervalidasi (`data/injected/*.json`) untuk memetakan ke 6 aturan.
- Implementasi `src/agent_a_localizer.py` berbasis `pyverilog.vparser.parser` (AST + lineno).
- Menguji 6 aturan sesuai spesifikasi: 
  1. `always @(posedge clk)` pakai `=` → seharusnya `<=`
  2. `always @(*)` pakai `<=` → seharusnya `=`
  3. Lebar bilangan > variabel tujuan (width mismatch / assignment width)
  4. `if (a)` vs maksud `&&`/`&` (logika vs bitwise) – pola mencurigakan
  5. State di `case` tidak ada di daftar state / unreachable/typo
  6. Umpan balik/sirkuit tidak stabil (deteksi loop via `networkx`)
- Membuat harness evaluasi lokalisasi: bandingkan `suspects[].line` dengan `bug_line` ground truth.
- Hitung metrik **Top-1**, **Top-3**, **MRR** (Mean Reciprocal Rank).
- Evaluasi minimal 20–30 soal (preferensi 30) untuk baseline awal.
- Menyimpan hasil ke `work/localizer_eval.csv` + ringkasan.

## Langkah Kerja

1. **Eksplorasi pola bug (1–2 jam)**
   - Ambil 15–20 sampel acak dari `data/injected/*.json` (sebaran operator beragam: logic_invert, if_negate, posedge_to_negedge, nonblocking_to_blocking, cmp_flip, sens_drop, initial_value).
   - Baca file `buggy` terkait (`data/buggy/*.v` atau path di JSON) untuk melihat konteks AST-friendly.
   - Klasifikasikan tiap bug ke aturan mana yang relevan (bisa lebih dari 1). Catat kasus yang belum tertutup 6 aturan.

2. **Spesifikasi detail 6 aturan (1 jam)**
   - **A1 – NB vs B di sequential**: deteksi `Assign`/blocking `=` di `always @(posedge/negedge clk)` → skor tinggi.
   - **A2 – B vs NB di combinational**: deteksi nonblocking `<=` di `always @*` → skor tinggi (kecuali kasus khusus jarang).
   - **A3 – Width**: periksa assignment `LHS width < RHS width` atau truncation implisit; perhatikan `Partselect`, `Concat`, konstanta.
   - **A4 – Logical vs Bitwise**: `if (a & b)` tanpa `&&` konteks boolean? atau `if(a)` tapi body/usage aneh? Fokus pada pola yang sering menyesatkan (bitwise dipakai sebagai kondisi).
   - **A5 – Case state**: analisis `Case` (unique/priority), bandingkan case item dengan enum/parameter state. Deteksi item tidak pernah tercapai? atau typo nilai.
   - **A6 – Feedback loop**: bangun dependency graph sinyal (read/write) via AST → deteksi cycle sederhana dengan `networkx`. Cocok untuk sequential/combinational feedback.
   - Tentukan **scoring** per aturan (0–1), **reason code**, dan urutan gabungan.

3. **Implementasi `src/agent_a_localizer.py` (3–4 jam)**
   - Modul utama: `Localizer` class dengan method `localize(buggy_path) -> List[Suspect]`
   - Parser: `pyverilog.vparser.parser.VerilogCodeParser` → parse ke AST, ambil lineno
   - Visitors/analisis terarah (bisa manual traversal AST nodes) untuk tiap aturan
   - Output terstandar: `{'line': int, 'signal': str|None, 'reason': str, 'confidence': float, 'rule': str, 'evidence': str|None}`
   - Hindari AI call. Pure rule-based.
   - Tambahkan CLI sederhana untuk uji manual: `python src/agent_a_localizer.py --file path/to/buggy.v`

4. **Harness evaluasi (2–3 jam)**
   - Buat `scripts/eval_localizer.py` (atau inline di `work/`): untuk tiap JSON di `data/injected/*.json`:
     - baca `bug_line`, `buggy` path (relatif/absolut)
     - run localizer → dapat suspects list (urut)
     - hitung rank bug_line: index+1 atau 0 jika tidak ada
     - catat top1/top3/mrr
   - Metrics:
     - `top1 = (count rank==1)/N`
     - `top3 = (count rank<=3)/N`
     - `mrr = mean(1/rank_i)` untuk yang ditemukan; atau treat missing sebagai 0? (jelaskan di laporan)
   - Evaluasi subset **30 soal** pertama (acak) – cukup representatif dan cepat iterasi.
   - Output: `work/localizer_eval.csv` (kolom: problem, operator, bug_line, found(bool), rank, top1_hit, top3_hit, reasons, topk_lines)
   - Ringkasan ke `work/localizer_eval_summary.txt`

## Target Evaluasi

Sesuai RENCANA.md §7: **akurasi lokalisasi baris 50–70%** (Top-1/Top-3). Target realistis minggu 3:

- **Top-1 >= 40%** (minimum) – layak untuk lanjut ke Agent B dengan penjaga baris
- **Top-3 >= 55%** (target) – cukup untuk menyempitkan pencarian
- **MRR >= 0.5** – konsisten
- **False negative < 40%** (bug_line tidak muncul sama sekali) – perlu dianalisis

Catatan: 50–70% adalah target akhir pipeline, minggu 3 cukup dapat baseline rule-based pertama.

## Asumsi

- `pyverilog` terinstall dan parser cukup untuk AST Verilog-2005/2012 subset yang dipakai VerilogEval.
- Ground truth `bug_line` akurat (berasal dari mutasi terkontrol).
- 6 aturan cukup untuk menutup mayoritas kasus pada dataset ini (berdasarkan inspeksi singkat Minggu 1–2: blocking/nonblocking, if, case, width, sens list, clock edge, initial).
- `networkx` tersedia untuk A6.

## Risiko & Mitigasi

| Risiko | Mitigasi |
|---|---|---|
| AST pyverilog gagal parse beberapa file (rare) | Tangani exception per file, skip file bermasalah, catat di eval. |
| A3–A5 butuh konteks lebih luas (type/param/state) | Mulai konservatif: hanya lapor saat pola kuat (high confidence). Hindari false positive berlebihan. |
| A6 (feedback loop) over-sensitive | Batasi ke dependency level sinyal dalam module, ignore port extern. Fokus deteksi cycle yang relevan. |
| Suspects terlalu banyak (>10–15) → noise untuk Agent B | Batasi output (top 10) dan pakai scoring + confidence. |
| Evaluasi 737 semua butuh waktu (AST parse) | Mulai 30 soal dulu. Jika stabil, bisa perluas. |
| Rank 0 (tidak ditemukan) mempengaruhi MRR | Tetap hitung; bedakan "not found" vs "found but rank>3". |

## Batas Waktu

8 jam (alokasi Minggu 3). Fokus pada implementasi + evaluasi baseline, bukan perfection.

## Kriteria Selesai (Deliverable)

- [ ] `src/agent_a_localizer.py` berfungsi (CLI + API `localize`)
- [ ] 6 aturan terimplementasi (minimal skeleton + A1–A2 solid, A3–A6 ada versi awal)
- [ ] `scripts/eval_localizer.py` (atau tool eval) menghasilkan `work/localizer_eval.csv`
- [ ] `work/localizer_eval_summary.txt` berisi Top-1, Top-3, MRR, N, %not found
- [ ] Evaluasi minimal **20–30 soal** selesai
- [ ] Ringkasan temuan: aturan mana yang paling efektif, miss-case utama
- [ ] Pelaksanaan.md Week 3 siap ditulis (setelah selesai)

## Catatan Desain

- **Keluaran terurut**: sort by `confidence desc`, lalu by `rule_priority desc`, lalu by line number (stabil).
- **Penjaga baris** (forward-looking): format suspects konsisten agar Agent B bisa enforce "hanya ubah baris di dalam suspects" nanti.
- **Idempotent & no side-effect**: hanya baca file.
- **Reason singkat & actionable**: contoh `"always @(posedge) uses '=' (should be '<=') at L42"`.