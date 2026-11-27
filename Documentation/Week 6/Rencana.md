> **ARSIP v1 (label 27 Nov 2026).** Dokumen fase v1 (Okt–Nov 2026), disimpan sebagai riwayat, bukan acuan. Scope, angka, dan status yang berlaku ada di `VERIFIX-FACTS.md`; rencana aktif di `VeriFix-Project-Details(new).md` (Blueprint v3).
>
> `RENCANA.md` / `VeriFix-Project-Details.md` yang disebut di sini sekarang bernama `VeriFix-Project-Details(old).md` (blueprint v2, arsip).

# Week 6 - Rencana

**Periode**: Minggu 6  
**Status**: Rencana (belum dilaksanakan)  
**Target Penyelesaian**: Sesuai timeline proyek (8 jam)

## 1. Tujuan

Membangun **Orchestrator** sesuai target timeline `RENCANA.md` Minggu 6: *"Orchestrator + rollback + batas keras"*. Orchestrator merangkai Agent A → Agent B → Agent C menjadi satu loop perbaikan otomatis: lokalisasi → perbaiki → validasi, dengan umpan balik trace dari Agent C ke Agent B (iteratif), **rollback** ke snapshot terbaik bila iterasi berikutnya lebih buruk, serta **batas keras** (total iterasi, total waktu, kuota API). Ini adalah fondasi untuk **GATE 2 (Minggu 7)**: pipeline jalan sendiri di 30 soal.

## 2. Landasan Konsep

### 2.1 Dari `RENCANA.md`

- **§8 Timeline**: Minggu 6 = *"Orchestrator + rollback + batas keras"*; Gate berikutnya = **GATE 2** (Minggu 7, 30 soal).
- **§4 Orchestrator**:
  - Loop A - B - C, **maksimal 5 iterasi per bug**.
  - **Rollback:** simpan snapshot terbaik, revert kalau iterasi berikutnya lebih buruk.
  - **Batas keras:** total iterasi + total waktu + kuota API.
- **§4 Agent B** → `Fixer.fix(code, suspects, spec, trace_feedback)` (implementasi Minggu 5, backend CLI `opencode run`, agent `plan`, replay cache `results/fix_*.json`).
- **§4 Agent C** → `Validator.validate(...)` menghasilkan `ValidationResult`; pada FAIL, trace feedback **≤ 10 baris** dikirim langsung ke Agent B (kontrak C→B, Minggu 4). Kembali ke Agent A **tidak** dilakukan di Minggu 6 (keputusan: FAIL + log saran saja).
- **§5 Anti-Curang Lapis 1 (WAJIB)**: `tb_guard.verify()` dijalankan **sebelum dan sesudah** pipeline; ada perubahan hash testbench → **tolak jawaban** (status `TAMPERED`).
- **§7**: target waktu per perbaikan < 1 menit; realistis untuk modul kecil dengan Icarus.
- **§10 Struktur Folder**: `src/orchestrator.py`, `results/` untuk JSON, `work/` untuk berkas simulasi sementara.

### 2.2 Kontrak integrasi yang dipegang

| Aspek | Spesifikasi |
|---|---|
| **Input per pasangan** | `data/injected/<problem>__<operator>__L<N>.json` → `{problem, operator, description, bug_line, mismatch, reference, testbench, buggy, fixed}` |
| **Agent A** | `Localizer().localize(path)` / `.localize_text(text)` → `List[Suspect(line, signal, reason, confidence, rule)]` (deterministik, tanpa AI) |
| **Agent B** | `Fixer().fix(code, suspects, spec, trace_feedback)` → `FixResult(candidate, changed_lines, guard_ok, cached, raw_response, error, attempts)`; **no-op ditolak**, line guard enforced, replay cache per `{backend, agent, model, temperature, messages}` |
| **Agent C** | `Validator().validate(fixed_v_path, tb_path, ref_v_path=...)` → `ValidationResult(status, mismatch, cycles, trace_lines≤10, reason, ...)` + **(baru di Mg6)** `mismatches` dan `first_divergence` untuk scoring rollback |
| **Arah feedback** | C → B langsung; setelah 5 iterasi gagal → **FAIL + log saran** (escalation ke Agent A = Minggu 7) |
| **Anti-curang** | `tb_guard.verify()` sebelum & sesudah tiap pasangan; kandidat selalu ditulis oleh pipeline (model tidak pernah menulis file) |

## 3. Ruang Lingkup Pekerjaan Minggu 6

### 3.1 Orchestrator — `src/orchestrator.py` (baru)

Semantik loop: **iterative repair** (keputusan): kode yang diperbaiki "berevolusi" — tiap iterasi Agent B menerima **kandidat terbaik sejauh ini** + trace feedback; bila percobaan baru lebih buruk, **rollback** ke snapshot terbaik.

```
run(pair):
  tb_guard.verify()                      # Lapis 1: tolak jika testbench berubah
  suspects = AgentA.localize_text(buggy)
  current, best = buggy, (buggy, score=∞)
  for i in 1..max_iters:
    jika batas waktu/API habis: break
    r = AgentB.fix(current, suspects, spec, trace_feedback)    # replay cache dipakai
    tb_guard.verify()                    # anti-curang setelah B
    jika r.error atau tidak ada kandidat: catat; lanjut
    cand = tulis ke work/orch/<pair>/iter<i>.v
    v = AgentC.validate(cand, tb, ref)
    score = skor(v)                      # PASS=0 < mismatch=N < compile-error=∞
    jika score < best.score: best = (cand, score); current = cand
    jika v.status == PASS: break
    trace = v.trace_lines[:10]           # C → B utk iterasi berikutnya
  tb_guard.verify()                      # verifikasi akhir
  simpan results/orch_<pair>.json + log work/orch/<pair>/run.log
```

- **Scoring rollback** (baru di `ValidationResult`): `PASS` = 0; FAIL = `mismatches` (dari log `"Mismatches: N"`, N lebih kecil lebih baik); kompilasi gagal = ∞. Untuk tie-break dipakai `first_divergence` (waktu divergensi lebih lambat = lebih dekat ke benar).
- **Rollback**: hanya kandidat yang skornya lebih baik dari `best` yang diterima menjadi `current`; kandidat yang sama/lebih buruk ditolak (working file tetap di snapshot terbaik).
- **Rekaman**: `results/orch_<pair>.json` berisi daftar iterasi (`{iter, guard_ok, cached, changed_lines, mismatches, first_divergence, status, api_call}`), jumlah rollback, jumlah panggilan API nyata, waktu total, status akhir (PASS/FAIL/TAMPERED/LIMIT).

### 3.2 Scoring — perubahan kecil di `src/agent_c_validator.py`

- Tambah field `mismatches: Optional[int]` (parse `"Mismatches: N"` dari log vvp) dan `first_divergence: Optional[int]` (waktu mismatch pertama, diisi dari jalur VCD/log yang sudah ada).
- Tidak mengubah kontrak lama; field baru default `None`.

### 3.3 Batas keras (hard limits)

| Batas | Default | Env |
|---|---|---|
| Iterasi per pasangan | `max_iters = 5` | `ORCH_MAX_ITERS` |
| Waktu per pasangan | `max_seconds = 900` | `ORCH_MAX_SECONDS` |
| Panggilan API nyata per pasangan | `max_api_calls = 15` | `ORCH_MAX_API_CALLS` |

- Panggilan API nyata = panggilan yang **tidak** kena replay cache (`cached=False`).
- Token (prompt+completion) diakumulasi dari `FixResult`/rekaman `results/fix_*.json`.

### 3.4 Driver batch — `scripts/run_pipeline.py` (baru)

- `--pairs N` (acak ber-seed), `--pair NAME` (pasangan spesifik), `--out DIR`.
- Menjalankan Orchestrator untuk banyak pasangan, menulis ringkasan CSV + tabel PASS/FAIL (fondasi **GATE 2 Minggu 7**: 30 soal).

### 3.5 Uji coba — `scripts/test_orchestrator.py` (baru)

Unit (tanpa API, memakai stub Fixer/Validator):
1. Urutan skor rollback: PASS < mismatch kecil < mismatch besar < compile-error.
2. Rollback: iterasi lebih buruk → `current` tetap di snapshot terbaik; lebih baik → diterima.
3. Batas keras: `max_iters`, `max_seconds`, `max_api_calls` dihentikan dengan benar.
4. Anti-curang: simulasikan testbench berubah saat run → status `TAMPERED` + abort.

E2E mini (API nyata, 3 pasangan, mix operator):
| Pair | Operator | Gaya | Catatan |
|---|---|---|---|
| `Prob012_xnorgate__logic_invert__L8` | logic_invert | assign | replay cache Week 5 → **0 kuota** |
| `Prob028_m2014_q4a__if_negate__L9` | if_negate | always/seq | iterasi C→B nyata |
| `Prob010_mt2015_q4a__op_swap__L8` | op_swap | assign | iterasi C→B nyata |

## 4. Deliverable Minggu 6

| File/Artefak | Deskripsi |
|---|---|
| `src/orchestrator.py` | Loop A→B→C + rollback + batas keras + rekaman `results/orch_*.json` |
| `src/agent_c_validator.py` (update) | Field `mismatches`, `first_divergence` untuk scoring rollback |
| `scripts/run_pipeline.py` | Driver batch menuju GATE 2 (Minggu 7) |
| `scripts/test_orchestrator.py` | Unit (stub) + E2E mini 3 pasangan |
| `results/orch_*.json`, `results/fix_*.json` | Rekaman eksekusi + panggilan API |
| `work/orch/*` + `work/*.log` | Kandidat tiap iterasi, log simulasi, log uji |
| `Documentation/Week 6/Rencana.md` | Rencana Minggu 6 (ini) |
| `Documentation/Week 6/Pelaksanaan.md` | Diisi setelah pelaksanaan |

## 5. Metode Pelaksanaan

| Tahap | Aktivitas | Estimasi Jam |
|---|---|---|
| 1. Dokumentasi rencana | Menulis `Documentation/Week 6/Rencana.md` | 0,5 |
| 2. Scoring Agent C | Tambah `mismatches` + `first_divergence` di `ValidationResult` | 0,5 |
| 3. Orchestrator inti | Loop A→B→C + iterative repair + rollback + rekaman | 3,0 |
| 4. Batas keras | waktu, iterasi, API calls + akumulasi token | 1,0 |
| 5. Driver batch | `scripts/run_pipeline.py` | 1,0 |
| 6. Uji & validasi | Unit stub + E2E 3 pasangan + perbaikan bug | 1,0 |
| 7. Dokumentasi | `Pelaksanaan.md` + konsistensi deliverable | 1,0 |
| **Total** | | **~8,0 jam** |

## 6. Target yang Ingin Dicapai

| Target | Nilai yang Dituju | Keterangan |
|---|---|---|
| Loop otomatis berjalan | 3 pasangan dijalankan A→B→C | E2E mini, PASS/FAIL dicatat jujur |
| Rollback berfungsi | kandidat lebih buruk ditolak/di-revert | teruji unit (stub) |
| Batas keras berfungsi | iters/waktu/API dihentikan sesuai nilai | teruji unit (stub) |
| Anti-curang | 0 testbench berubah saat run | `tb_guard.verify()` sebelum & sesudah |
| Replay cache | panggilan identik = 0 kuota | pasangan Prob012 dari cache Week 5 |
| Rekaman | `results/orch_*.json` per pasangan | berisi riwayat iterasi + skor |

## 7. Risiko & Mitigasi

| Risiko | Kemungkinan | Mitigasi |
|---|---|---|
| Model gratis tidak konsisten (no-op / tanpa blok kode) | Sedang | Penjaga no-op + retry Agent B (Mg5); Orchestrator meneruskan trace feedback & mencatat jujur |
| Loop tidak konvergen | Sedang | `max_iters=5` + `max_seconds` + `max_api_calls`; hasil FAIL dicatat + log saran |
| Rollback menolak perbaikan sah (scoring salah) | Sedang | Skor berbasis `mismatches` + `first_divergence`; PASS selalu diterima; unit test scoring |
| Iterative repair menggeser nomor baris suspect | Sedang | Kandidat hanya diterima bila line guard lolos (Mg5); suspects difilter ke baris yang masih ada |
| Consume kuota berlebihan | Sedang | Replay cache; batas API per pasangan; E2E hanya 3 pasangan |
| Konflik dengan perubahan paralel (Agent A/inject belum di-commit) | Rendah | Tidak menyentuh file tersebut; kerja di file Week 6 saja |

## 8. Referensi

- `RENCANA.md` — §4 (Orchestrator, Agent B, Agent C), §5 (Anti-Curang Lapis 1), §7 (target waktu), §8 (Timeline Mg6), §10 (Struktur Folder).
- `Documentation/Week 4/Pelaksanaan.md` — kontrak C→B (trace ≤10 baris).
- `Documentation/Week 5/Pelaksanaan.md` — Agent B (Fixer), backend CLI, replay cache, line guard, no-op guard.
- `src/agent_b_fixer.py` — API `Fixer.fix(...)`, `FixResult`.
- `src/agent_c_validator.py` — API `Validator.validate(...)`, `ValidationResult`.
- `src/agent_a_localizer.py` — API `Localizer`, `Suspect`.
- `tools/tb_guard.py` — `snapshot()` / `verify()`.

## Status Akhir Rencana Minggu 6

**Rencana Minggu 6 siap dilaksanakan.** Fokus: Orchestrator (loop A→B→C iterative + rollback + batas keras), scoring rollback via `mismatches`/`first_divergence` di Agent C, driver batch menuju GATE 2, dan uji E2E mini 3 pasangan (1 cached + 2 fresh). Akses API memakai backend CLI (temuan Mg5), semua panggilan di-replay via cache.