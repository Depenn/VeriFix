> **ARSIP v1 (label 27 Nov 2026).** Dokumen fase v1 (Okt–Nov 2026), disimpan sebagai riwayat, bukan acuan. Scope, angka, dan status yang berlaku ada di `VERIFIX-FACTS.md`; rencana aktif di `VeriFix-Project-Details(new).md` (Blueprint v3).
>
> Ringkasan di FACTS §6b.

# Audit Pra-GATE 2 (5 November 2026)

**Fase:** beres-beres sebelum fase 7 (GATE 2)
**Commit sebelum audit:** `59fd90b` · **sesudah:** lihat `git log`
**Ringkasan satu kalimat:** sebelum menjalankan 30 pasangan untuk GATE 2, kami
mengaudit seluruh kode dan menemukan **satu bug besar yang akan membuat loop
perbaikan tidak berguna**, satu kebocoran kunci jawaban yang terlewat, dan
beberapa masalah ketahanan. Semuanya sudah diperbaiki dan dikunci dengan test.

---

## Kenapa audit ini perlu

Sampai 2 Nov, **26 dari 26 rekaman run** di `results/` lulus di iterasi
pertama. Artinya jalur yang paling penting untuk GATE 2 (iterasi 2–5,
rollback, feedback Agent C → Agent B) **belum pernah jalan sungguhan**.
Hanya diuji dengan stub. GATE 2 dan fase 8–9 akan memakai pasangan yang
lebih sulit, jadi jalur ini pasti terpakai.

---

## Temuan #1 (BESAR): iterasi 2–5 hanya mengulang jawaban yang sama dari cache

### Temuan
Agent B menyimpan setiap jawaban AI di *replay cache*, dengan kunci = hash
dari prompt. Setelah kandidat ditolak (rollback), iterasi berikutnya
mengirim **prompt yang persis sama**: kode yang sama, baris curiga yang sama,
dan feedback yang sama. Akibatnya kunci cache juga sama, sehingga jawaban
gagal yang tadi diputar ulang **tanpa memanggil AI**.

Bukti (test `test_rejected_attempt_is_not_replayed_from_cache`, dijalankan
pada kode lama):

```
AssertionError: model hanya dipanggil 1x dalam 3 iterasi
```

**Dampak kalau tidak diperbaiki:** di GATE 2, setiap pasangan yang gagal di
iterasi 1 pasti gagal total. "Maks 5 iterasi" sebenarnya cuma 1 percobaan.
Tingkat keberhasilan yang dilaporkan akan lebih rendah dari kemampuan
sistem yang sebenarnya, dan rekaman akan menunjukkan `api_calls=1` dengan
`iterations=5`.

### Perbaikan
- `src/orchestrator.py`: setiap percobaan yang ditolak diringkas oleh
  `describe_attempt()`, misalnya
  `Changed line 8: \`assign y = a | b;\` -> \`assign y = a;\` -> FAIL, 9 mismatches`,
  lalu dikirim ke Agent B di iterasi berikutnya. Riwayat dikosongkan setiap
  kali ada kandidat baru yang diterima.
- `src/agent_b_fixer.py`: prompt mendapat bagian
  *"Previous attempts on this code that did NOT fix the bug (do not repeat them)"*.
  Prompt jadi berbeda, jadi kunci cache juga berbeda, dan model mendapat
  informasi yang berguna.
- Isi riwayat hanya berasal dari kode kandidat dan hasil simulasi. **Tidak
  ada kunci jawaban** (operator, deskripsi bug, nomor baris asli).
- Tanpa riwayat (iterasi 1), prompt sama persis dengan format lama
  (`test_no_history_keeps_old_prompt_format`).

---

## Temuan #2: kebocoran spesifikasi yang terlewat di `compare_backends.py`

### Temuan
Perbaikan 2 Nov (masalah #1 di `Perbaikan Validitas`) hanya mengganti
`run_pipeline.py`. `scripts/compare_backends.py` masih mengirim
`data.get("description")` (deskripsi bug = kunci jawaban) sebagai spec.

### Perbaikan
- Diganti `load_spec(data["problem"])`.
- Test statis baru `test_no_script_feeds_bug_description_as_spec` memindai
  semua `src/*.py` dan `scripts/*.py`. Test ini **gagal** pada versi lama dan
  lulus setelah perbaikan. Satu-satunya pengecualian adalah
  `leak_ablation.py`, yang memang sengaja membuat kondisi bocor untuk eksperimen.

---

## Temuan #3: Agent C bisa membuat batch crash dan membaca hasil lama

| Masalah | Akibat | Perbaikan |
|---|---|---|
| `subprocess.TimeoutExpired` dari `vvp`/`iverilog` tidak ditangkap | Kandidat AI dengan loop kombinasional membuat **seluruh batch 30 pasangan berhenti** | Ditangkap → `FAIL` dengan alasan `simulation timeout` / `compile timeout` |
| `wave.vcd`/`sim.vvp` run sebelumnya tidak dihapus | Kalau run gagal sebelum menulis VCD, waktu divergensi kandidat lama yang terbaca (memengaruhi skor rollback) | Artefak lama dihapus sebelum tiap validasi |
| Compile error tanpa pesan | Agent B tidak tahu kenapa kandidatnya gagal | `trace_lines` memuat pesan iverilog (tanpa path absolut) |
| Feedback hanya `mismatch detected at time #T` | Agent B tidak tahu output mana yang salah | Petunjuk per output dari testbench, mis. `Hint: Output 'walk_right' has 40 mismatches. First mismatch occurred at time 1050.` + `Mismatches: N in M samples` |
| `iverilog` hanya dicari di PATH | Gagal kalau PATH tidak memuat MSYS2 | Fallback ke `C:\msys64\ucrt64\bin` |

Aturan **PASS tidak berubah**: tetap hanya `Mismatches: 0 in N samples`.
Petunjuk per output hanya untuk feedback, tidak pernah untuk keputusan.
VCD sekarang opsional (hanya untuk waktu divergensi).

---

## Temuan #4: Orchestrator

| Masalah | Perbaikan |
|---|---|
| `ref_path=None` dikirim sebagai string `"None"` → Agent C gagal "ref.v not found" | Dikirim sebagai `None` |
| PASS langsung keluar **tanpa** cek hash testbench akhir (docstring bilang ada) | Cek akhir dijalankan untuk semua hasil, termasuk PASS |
| Status `LIMIT` tidak mencatat kandidat terbaik | `best_candidate_path` ikut dicatat |
| Baris curiga Agent A tidak direkam | `iterations[].suspects` (urut peringkat). Ini perlu untuk analisis fase 8–9 |

---

## Temuan #5: `tb_guard` hanya mengunci testbench, bukan referensi

Agent C membandingkan kandidat dengan `RefModule` dari `_ref.sv`. Mengubah
file itu sama curangnya dengan mengubah testbench, tapi sebelumnya tidak
dikunci.

- `tools/tb_guard.py` sekarang mengunci `*_test.sv` **dan** `*_ref.sv`
  (312 berkas).
- Sebelum snapshot baru dibuat, diverifikasi dulu bahwa: (a) 156 testbench
  cocok dengan snapshot lama, (b) 156 `_ref.sv` di `Dataset/patched/` identik
  byte-per-byte dengan `Dataset/Verilog-eval/`, (c) `git status` bersih untuk
  `Dataset/patched/`.

---

## Temuan #6: daftar top-10 Agent A berisi baris duplikat

Satu baris yang cocok dengan beberapa aturan (misalnya `NEG_RHS` + `ASSIGN`)
memakan 2–3 slot. Di **514 dari 737** pasangan, "top-10" berisi kurang dari
10 baris berbeda. Akibatnya Agent B mendapat lebih sedikit baris curiga,
dan Top-3 Agent A tidak sebanding dengan baseline acak (yang menghitung
baris unik).

- `Localizer.localize_text()` sekarang mengembalikan satu entri per baris
  (aturan dengan skor tertinggi). Aturan lain dicatat di `reason`.
- **Aturan dan skor tidak diubah**, jadi Agent A tetap "dibekukan".
- `eval/localizer_eval.py`: varian "tanpa aturan khusus-operator" memfilter
  aturan dulu, baru menyatukan per baris (supaya adil).

| | Sebelum | Sesudah |
|---|---|---|
| **Heldout (angka resmi)** | 48,9% / 71,7% / 0,620 | **48,9% / 71,7% / 0,620** (tidak berubah) |
| Heldout tanpa aturan khusus | 9,6% / 29,8% / 0,243 | 9,6% / 29,8% / 0,243 |
| Dev | 68,8% / 89,5% / 0,805 | 68,8% / 91,2% / 0,807 |
| Semua 737 | 61,5% / 82,9% / 0,737 | 61,5% / 84,0% / 0,738 |

---

## Temuan #7: skrip berbahaya dan sampah di `scripts/`

13 skrip `scripts/write_agent_a*.py` **menimpa `src/agent_a_localizer.py`**
dengan versi lama kalau dijalankan. Ini berbahaya karena aturan Agent A
sudah dibekukan. `scripts/test_fixer.py` juga menjalankan
`tb_guard snapshot`, yang **menerima kondisi testbench saat itu sebagai
benar** dan melemahkan anti-curang.

Dihapus (tetap ada di riwayat git):

| Berkas | Pengganti |
|---|---|
| `write_agent_a.py`, `write_agent_a2..12.py`, `write_agent_a3b.py` (13) | — (versi final ada di `src/`) |
| `test_orchestrator.py` (unit) | `tests/test_orchestrator.py` (sekarang ikut pytest) |
| `test_fixer.py` (unit) | `tests/test_fixer.py` |
| `test_validator.py` | `tests/test_validator_verdict.py` |
| `eval30.py`, `eval_localizer.py` | `eval/localizer_eval.py` |
| `t.py`, `debug26.py`, `testregex.py`, `analyze_miss2.py`, `find_mismatch*.py` (3) | — (coretan debugging) |

E2E yang dulu ada di `test_orchestrator.py --e2e` sekarang cukup lewat
`python scripts/run_pipeline.py --pair ...`.

---

## Temuan #8: `run_pipeline.py` belum siap untuk batch panjang

- Exception di satu pasangan menghentikan seluruh batch dan CSV hilang
  (CSV baru ditulis di akhir). Sekarang tiap pasangan dibungkus `try`;
  error dicatat sebagai `ERROR`, dan CSV ditulis ulang setiap pasangan selesai.
- Kolom baru di `batch_summary.csv`: `operator`, `bug_line`, `bug_rank_A`
  (peringkat baris bug asli di daftar Agent A iterasi 1, **hanya untuk
  analisis**, tidak dikirim ke pipeline), dan `changed_lines`.

---

## Verifikasi

| Pemeriksaan | Sebelum | Sesudah |
|---|---|---|
| `python -m pytest tests -q` | 767 lulus (orchestrator & Agent B **tidak** tercakup) | **808 lulus** (800 sebelum guard diperketat) |
| Test baru yang gagal di kode lama | — | 6 orchestrator + 1 kebocoran + timeout/feedback Agent C |
| `python tools/tb_guard.py verify` | 156 testbench cocok | 312 berkas cocok |
| `python eval/localizer_eval.py` | heldout 48,9 / 71,7 / 0,620 | sama |
| Konsistensi dataset (`bug_line` = satu-satunya baris beda) | — | 737/737 |

### End-to-end dengan AI sungguhan (`big-pickle`, 5 Nov)

`results/verify_2026-11-05/`: 3 pasangan Minggu 6, plus 3 pasangan heldout
yang **sulit untuk Agent A** (baris bug di peringkat 5, 6, dan tidak ada di
daftar sama sekali).

| Pasangan | `bug_rank_A` | Hasil | Panggilan AI | Waktu |
|---|---|---|---|---|
| Prob012 xnorgate `logic_invert` L8 | 1 | PASS | 1 | 13,3 s |
| Prob028 m2014_q4a `if_negate` L9 | 1 | PASS | 1 | 9,9 s |
| Prob010 mt2015_q4a `op_swap` L8 | 1 | PASS | 1 | 2,6 s |
| Prob150 fsmonehot `op_swap` L23 | 5 | PASS | 1 | 7,2 s |
| Prob142 lemmings2 `cmp_flip` L33 | 6 | PASS | 1 | 7,3 s |
| Prob144 conwaylife `op_swap` L25 | **0** (tidak ada) | PASS (lihat temuan #9) | 1 | 236,7 s |

- **6/6 PASS**, semua di iterasi 1. Sampel kecil dan sengaja dipilih, jadi
  **bukan** angka tingkat keberhasilan.
- `tb_guard verify` setelah run: 312 berkas cocok.
- Replay: menjalankan ulang Prob012 + Prob144 dari salinan folder ini
  menghasilkan PASS dengan **0 panggilan AI**.
- Karena semuanya lulus di iterasi 1, jalur rollback + riwayat **masih belum
  terpakai dengan AI sungguhan**. Jalur itu diuji dengan kelas `Fixer` asli
  dan model palsu (`test_rejected_attempt_is_not_replayed_from_cache`).

---

## Temuan #9: line guard bisa diakali dengan "menjejalkan" statement (diperketat 5 Nov)

Pada Prob144, baris bug (25) **tidak ada** di daftar Agent A. AI tetap
lulus dengan mengubah baris 24 (yang ada di daftar):

```verilog
// baris 24 asli
for (int j=0;j<16;j++) begin
// baris 24 versi AI (dipersingkat)
for (int j=0;j<16;j++) begin q[i*16+j] <= (...versi benar...); if (i==0)
// baris 25 (bug, TIDAK diubah) sekarang hanya jalan saat i==0
      q[i/16+j] <= ...
```

Secara fungsi ini benar: simulator lulus, dan saat `i==0`, `q[i/16+j]` sama
dengan `q[i*16+j]`. Tapi patch-nya besar (satu statement utuh ditambahkan) dan
**menetralkan baris di luar daftar curiga tanpa menyentuhnya**. Line guard
hanya menghitung baris yang berubah teksnya, jadi lolos.

Kenapa penting untuk fase 8 vs 9: kalau AI bisa memperbaiki bug di luar
daftar curiga dengan cara ini, efek Agent A jadi kabur. Selain itu, guard
saat ini memang mengizinkan **baris baru disisipkan** di sebelah baris curiga
(toleransi ±1), jadi trik serupa juga bisa dilakukan lewat sisipan.

Ada dua pilihan: (1) perketat guard, atau (2) biarkan tapi catat ukuran patch.
**Keputusan: perketat guard** (pilihan 1).

### Perbaikan
`src/agent_b_fixer.py`, fungsi baru `guard_check()` (dipakai `line_guard()`).
Kandidat ditolak kalau:

| Aturan | Contoh yang ditolak |
|---|---|
| Ada baris di luar daftar curiga (±1) yang berubah (aturan lama) | mengubah port |
| **Ada baris kode baru yang disisipkan** (baru) | `assign y = ~(a^b);` + baris baru `assign y = a^b;` |
| **Ada baris kode yang dihapus** (baru) | menghapus baris curiga |
| **Ada baris yang jumlah `;` di luar kurung atau kata kunci statement-nya bertambah** (`if`, `else`, `begin`, `end`, `assign`, `case`, `for`, ...) (baru) | trik Prob144 di atas |

Yang tetap boleh: mengganti token atau ekspresi, menambah kurung, komentar,
mengubah indentasi, dan baris kosong. `;` di dalam kurung (header `for`)
tidak dihitung.

Pendukung lain:
- Aturan ini juga ditulis di prompt sistem Agent B (aturan 4), dan pesan
  retry menjelaskan pelanggaran yang mana.
- Rekaman cache lama yang tidak lolos guard baru **tidak diputar ulang**.
  Model dipanggil lagi.
- Orchestrator juga menolak kandidat dengan `guard_ok=False`.

### Bukti
| Pemeriksaan | Hasil |
|---|---|
| Kandidat asli AI untuk Prob144 (`iter01.v`) | guard lama: **diterima** · guard baru: **ditolak** (`line 24: adds a new statement on this line`) |
| Kunci jawaban 737 pasangan (`fixed` vs `buggy`, daftar curiga = baris bug saja, toleransi 0) | **737/737 lolos**, jadi tidak ada penolakan palsu pada perbaikan yang benar |
| Test baru | 8 test di `tests/test_fixer.py` |

### End-to-end ulang dengan guard baru (`results/verify_2026-11-05_guard/`)

6 pasangan yang sama, AI sungguhan. Semua panggilan baru, karena prompt
sistem berubah.

| Pasangan | Hasil | Baris diubah | Waktu |
|---|---|---|---|
| Prob012 `logic_invert` L8 | PASS | 8 | 5,7 s |
| Prob028 `if_negate` L9 | PASS | 9 | 2,9 s |
| Prob010 `op_swap` L8 | PASS | 8 | 3,2 s |
| Prob150 `op_swap` L23 | PASS | 23 | 4,8 s |
| Prob142 `cmp_flip` L33 | PASS | 33 | 7,2 s |
| Prob144 `op_swap` L25 | PASS | **25** | 148,2 s |

- **6/6 PASS**, tidak ada kandidat yang ditolak guard. Jadi guard baru tidak
  menghalangi perbaikan yang sah pada sampel ini.
- Prob144 sekarang memperbaiki baris bug asli (`q[i/16+j]` → `q[i*16+j]`,
  identik dengan referensi), bukan lewat penetralan. Baris 25 boleh diubah
  karena masih dalam toleransi ±1 dari baris curiga 24.
- Replay Prob012 + Prob144 dari salinan folder ini: PASS, 0 panggilan AI.
- `tb_guard verify`: 312 berkas cocok.
- Folder `results/verify_2026-11-05/` (sebelum guard diperketat) dibiarkan
  sebagai arsip. Rekaman Prob144 di sana tidak lolos guard baru, jadi tidak
  akan diputar ulang.

---

## Yang belum dikerjakan (sengaja, bagian fase berikutnya)

1. **Eskalasi ke Agent A** setelah Agent B gagal berulang. Ini rencana fase 7.
   Catatan: di iterasi ≥2 Agent A memang dijalankan ulang, tapi pada kode
   yang sama, jadi hasilnya sama.
2. **Mode "tanpa Agent A"** untuk fase 9 belum ada.
3. Rekaman lama di `results/fix_*.json` dan `results/orch_*.json` (12 Okt)
   dibuat dengan spec bocor. Berkasnya dibiarkan sebagai arsip, tapi run
   resmi harus memakai `--out` folder baru (mis. `results/gate2`).
