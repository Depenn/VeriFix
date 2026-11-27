> **ARSIP v1 (label 27 Nov 2026).** Dokumen fase v1 (Okt–Nov 2026), disimpan sebagai riwayat, bukan acuan. Scope, angka, dan status yang berlaku ada di `VERIFIX-FACTS.md`; rencana aktif di `VeriFix-Project-Details(new).md` (Blueprint v3).
>
> `RENCANA.md` / `VeriFix-Project-Details.md` yang disebut di sini sekarang bernama `VeriFix-Project-Details(old).md` (blueprint v2, arsip).

# Week 6 - Pelaksanaan

**Periode**: Minggu 6  
**Status**: Selesai  
**Tanggal Pelaksanaan**: 12 Oktober 2026

## Ringkasan

Orchestrator (loop A→B→C + rollback + batas keras) tuntas, sesuai `RENCANA.md` §8 Minggu 6 dan `Documentation/Week 6/Rencana.md`. Pipeline dijalankan **end-to-end pada 3 pasangan bug dengan hasil PASS 3/3**, memakai backend CLI `opencode run` + agent `plan` (temuan Week 5). Replay cache terbukti memotong kuota pada pengulangan prompt identik (1 pasangan berjalan dengan **0 panggilan API**).

Sesuai keputusan rencana, loop memakai semantik **iterative repair**: kode terbaik sejauh ini "berevolusi", perbaikan yang lebih buruk dari snapshot terbaik **di-rollback**. Batas keras (iterasi / waktu / panggilan API) diimplementasikan dan diuji dengan stub, serta Lapis 1 anti-curang dijalankan **sebelum & sesudah** pipeline.

## 1. Orchestrator (`src/orchestrator.py`)

### 1.1 Alur per pasangan

```
tb_guard.verify()                        # Lapis 1: sebelum pipeline
iter 0 (baseline): validate kode buggy   # referensi skor, tanpa API
loop i = 1..max_iters:
  -> cek batas waktu & kuota API
  Agent A  -> localize(kode terbaik saat ini)         (tanpa AI, gratis)
  Agent B  -> Fixer.fix(kode terbaik, suspects, spec, trace_feedback)
              [replay cache aktif; no-op ditolak; line guard enforced]
  tb_guard.verify()                      # Lapis 1: setelah B
  Agent C  -> validate(kandidat, tb, ref) -> status + mismatches + divergensi
  score(kandidat) < score(best)  -> TERIMA (best = kandidat; trace C→B diperbarui)
  score(kandidat) >= score(best) -> ROLLBACK (kandidat ditolak; tetap snapshot terbaik)
  status == PASS -> selesai
tb_guard.verify()                        # Lapis 1: verifikasi akhir
```

Trace feedback C→B (≤10 baris) hanya diperbarui saat kandidat **diterima**, sehingga iterasi berikutnya selalu memperbaiki kode terbaik dengan informasi kegagalannya sendiri. Baseline (iter 0) dihitung dari kode buggy sebagai patokan rollback — perbaikan yang tidak lebih baik dari kode asli pun ditolak.

### 1.2 Scoring rollback (baru di Agent C)

Prioritas skor (semakin kecil semakin baik):

| Kelas | Skor | Keterangan |
|---|---|---|
| `PASS` | `(0, 0, 0)` | Diterima, loop selesai |
| `FAIL` + `mismatches=N` | `(1, N, -divergensi)` | N lebih kecil lebih baik; divergensi lebih lambat lebih baik |
| gagal compile / tak terukur | `(2, 0, ...)` | Paling buruk |

`mismatches` diperoleh dari log testbench (`Mismatches: N`), `first_divergence` dari waktu mismatch pertama — dua field baru pada `ValidationResult` (`src/agent_c_validator.py`) dengan default `None` sehingga kontrak lama tidak berubah.

### 1.3 Batas keras

| Batas | Default | Dikonfigurasi via | Teruji |
|---|---|---|---|
| Iterasi per pasangan | 5 | `ORCH_MAX_ITERS` | unit (stub) |
| Waktu per pasangan (s) | 900 | `ORCH_MAX_SECONDS` | unit (stub) |
| Panggilan API nyata | 15 | `ORCH_MAX_API_CALLS` | unit (stub) |

Panggilan API nyata = panggilan yang **tidak** kena replay cache. Status akhir bisa `PASS`, `FAIL` (max_iters), `LIMIT` (waktu/kuota), atau `TAMPERED` (testbench berubah — abort seketika).

### 1.4 Rekaman

- `results/orch_<pair>.json` — status, penyebab, riwayat tiap iterasi (baseline, cached, guard, changed_lines, mismatches, divergensi, diterima/tidak), jumlah rollback, jumlah panggilan API, waktu total, token, path kandidat terbaik.
- `work/orch/<pair>/` — `baseline_buggy.v`, `iterNN.v` per kandidat, `run.log`.
- Token diakumulasi dari rekaman `results/fix_*.json` bila tersedia (backend CLI tidak melaporkan `usage` — lihat §7).

## 2. Driver batch (`scripts/run_pipeline.py`)

Menjalankan Orchestrator untuk banyak pasangan (fondasi **GATE 2 / Minggu 7 — 30 soal**): `--pair <nama>` (spesifik), `--pairs N --seed S` (acak ber-seed), `--out`/`--work`. Menulis ringkasan CSV `batch_summary.csv`. Testbench & referensi di-resolve dari `Dataset/patched/`.

## 3. Uji coba (`scripts/test_orchestrator.py`)

### 3.1 Unit (tanpa API — stub Fixer/Validator/Localizer/tb_checker)

| Uji | Perilaku | Hasil |
|---|---|---|
| Urutan skor | PASS < mismatch kecil < mismatch besar < compile-error; divergensi lambat > cepat | PASS |
| Rollback accept/reject | iter lebih buruk → `accepted=False` (current tetap baseline); lebih baik → diterima; PASS → selesai; `rollbacks==1` | PASS |
| Batas `max_iters=2` | status `FAIL reason=max_iters`, rekaman = baseline + 2 iterasi | PASS |
| Batas `max_api_calls=1` | panggilan ke-2 ditolak di gerbang loop → `LIMIT reason=max_api_calls` | PASS |
| Batas `max_seconds=0` | langsung `LIMIT reason=max_seconds` setelah baseline | PASS |
| Anti-curang sebelum pipeline | testbench dilaporkan berubah → `TAMPERED`, `api_calls==0` | PASS |
| Baseline sudah PASS | selesai tanpa panggilan API, `reason=baseline already passes` | PASS |

Log: `work/test_orch_unit.log`. Sisa 24 tes proyek (`pytest`) dan E2E Week 5 (`scripts/test_fixer.py`) tetap **hijau**; `tools/tb_guard.py verify` → *"all testbench hashes match"*.

### 3.2 E2E mini — 3 pasangan (API nyata)

| Pasangan | Operator | Gaya | Baseline | Hasil | API | Waktu | Catatan |
|---|---|---|---|---|---|---|---|
| `Prob012_xnorgate__logic_invert__L8` | logic_invert | assign | FAIL mism=219 @#5 | **PASS** | **0** | 0,24 s | replay cache (prompt identik) |
| `Prob028_m2014_q4a__if_negate__L9` | if_negate | always/seq | FAIL mism=48 @#20 | **PASS** | 1 | 4,03 s | fix baris 9, iterasi pertama |
| `Prob010_mt2015_q4a__op_swap__L8` | op_swap | assign | FAIL mism=105 @#20 | **PASS** | 1 | 85,28 s | fix baris 8; 1 panggilan model lambat |

Ringkasan rekaman `results/orch_*.json`:

```
Prob010_mt2015_q4a__op_swap__L8     PASS  api=1 rollback=0 elapsed=85.28 iters=2
Prob012_xnorgate__logic_invert__L8  PASS  api=0 rollback=0 elapsed=0.24  iters=2
Prob028_m2014_q4a__if_negate__L9    PASS  api=1 rollback=0 elapsed=4.03  iters=2
```

Log penuh: `work/test_orch_e2e.log`. Semua kandidat ditulis oleh pipeline; `guard_ok=True` di tiap iterasi; tidak ada rollback yang terpaksa pada 3 pasangan ini (semua membaik di iterasi 1 — proximal, sesuai sifat bug sintaksis/aljabar yang di-inject).

## 4. Perilaku di lapangan (cuplikan `run.log` — Prob028)

```
[iter 0 baseline] FAIL mismatches=48 div=20
[iter 1] Agent A suspects: [8, 9]
[iter 1] Agent B guard_ok=True cached=False changed=[9] attempts=1 err=None (3.7s)
[iter 1] Agent C PASS mismatches=0 div=None ::
[iter 1] DITERIMA -> kandidat baru (skor (0, 0, 0))
[iter 1] PASS -> selesai
```

`results/orch_Prob028...json` merekam 2 iterasi: baseline (FAIL) lalu iter01 diterima (PASS, mismatches=0, changed_lines=[9]).

## 5. Temuan & perbaikan saat pelaksanaan

1. **`UnboundLocalError: re`** — `import re` sebelumnya berada di dalam blok `if mismatch_time is None`, sehingga parse `Mismatches: N` (fitur baru) melempar *name error* saat simulator sudah memberi `mismatch_time`. **Fix**: `import re` dipindah ke module scope `agent_c_validator.py`; E2E langsung jalan.
2. **Cache Week 5 tidak kena pada percobaan pertama** Prob012 (`cached=False`, 1 panggilan nyata): pesan prompt sedikit berbeda (format suspect/cuplikan dari `agent_a_localizer` versi kalibrasi sesi paralel). Panggilan itu terekam; **pengulangan prompt identik berikutnya → `cached=True`, api=0**. Bukti replay cache bekerja sebagaimana dirancang.
3. **Stub uji wajib mengisi `candidate`** — `FixResult` menuntut argumen `candidate`; stub "error-only" harus diisi `candidate=None` (`scripts/test_orchestrator.py`).

## 6. Deliverable Minggu 6

| File/Artefak | Keterangan |
|---|---|
| `src/orchestrator.py` | Loop A→B→C iterative + rollback + batas keras + rekaman `results/orch_*.json` |
| `src/agent_c_validator.py` (update) | Field `mismatches` + `first_divergence` (scoring rollback) |
| `scripts/run_pipeline.py` | Driver batch (fondasi GATE 2 Minggu 7) |
| `scripts/test_orchestrator.py` | 7 unit (stub) + E2E 3 pasangan |
| `results/orch_*.json` (3) | Rekaman eksekusi tiap pasangan |
| `results/fix_*.json` (4) | Rekaman panggilan Agent B + replay cache |
| `work/orch/<pair>/` | Kandidat tiap iterasi, `run.log` |
| `work/test_orch_unit.log`, `work/test_orch_e2e.log` | Log pengujian |
| `Documentation/Week 6/Rencana.md` + `Pelaksanaan.md` | Rencana + dokumen ini |

## 7. Batasan & catatan

1. **`usage` token 0 untuk backend CLI** — `opencode run` tidak melaporkan token (batasan Week 5); akumulasi token membaca rekaman `fix_*.json` bila ada, sehingga kolom `tokens` di `orch_*.json` bernilai 0. Batas keras kuota memakai **jumlah panggilan**, bukan token.
2. **Latensi model sangat bervariasi** — Prob010 85 s untuk satu panggilan (dalam batas `max_seconds=900`). Prioritas target `<1 menit` berlaku untuk keseluruhan iterative-repair terpaksa; single call bisa lebih lama.
3. **Rollback baru benar-benar teruji terpakai di unit test** — pada 3 pasangan E2E, perbaikan diterima di iterasi pertama sehingga jalur rollback tidak terpaksa. Logika penolakan + penyimpanan snapshot terbaik tetap terverifikasi oleh unit test `test_rollback_accept_and_reject`.
4. **Escalation ke Agent A** (balik ke lokalisasi ulang bila B gagal ≥5 iterasi) **belum** diimplementasikan di Minggu 6 — sesuai keputusan: hasil 5 iterasi gagal = `FAIL` + log saran. Ini bagian dari pekerjaan Minggu 7 (GATE 2).
5. Semua artefak minggu ini **belum di-commit** (mengikuti instruksi user); perubahan sesi paralel (Week 3 / Agent A, `inject.py`, `eval/`) tidak disentuh.

## Status Akhir

**Minggu 6 SELESAI.** Orchestrator (A→B→C + iterative repair + rollback + batas keras) berfungsi: unit 7/7 hijau, E2E 3/3 pasangan **PASS** (2 panggilan API nyata di rekaman akhir, 1 pasangan 0 kuota via replay cache), Lapis 1 anti-curang dijalankan sebelum & sesudah pipeline tanpa alarm. Siap menuju **Minggu 7 — GATE 2**: eksekusi batch 30 soal via `scripts/run_pipeline.py` + escalation ke Agent A bila perlu.