> **ARSIP v1 (label 27 Nov 2026).** Dokumen fase v1 (Okt–Nov 2026), disimpan sebagai riwayat, bukan acuan. Scope, angka, dan status yang berlaku ada di `VERIFIX-FACTS.md`; rencana aktif di `VeriFix-Project-Details(new).md` (Blueprint v3).
>
> Spec untuk Agent B di sini diambil dari `description` bug = kunci jawaban; diperbaiki 2 Nov, spec sekarang dari `Dataset/Verilog-eval/<problem>_prompt.txt` (FACTS §6 #1).
>
> `RENCANA.md` / `VeriFix-Project-Details.md` yang disebut di sini sekarang bernama `VeriFix-Project-Details(old).md` (blueprint v2, arsip).

# Week 5 - Rencana

**Periode**: Minggu 5  
**Status**: Rencana (belum dilaksanakan)  
**Target Penyelesaian**: Sesuai timeline proyek (8 jam)

## 1. Tujuan

Membangun **Agent B (The Fixer)** sesuai target timeline `RENCANA.md` Minggu 5: *"Agent B (API + penjaga baris)"*. Fokus utama adalah memanggil model AI lewat API (OpenAI-compatible, `temperature=0`), membangun prompt yang terarah (spec + suspect dari Agent A ±5 baris konteks + trace feedback dari Agent C), menerapkan **penjaga baris (line guard)** agar patch tetap surgical, serta menyimpan semua jawaban ke `results/*.json` untuk replay tanpa memakai kuota. Selain itu dikerjakan **Lapis 1 anti-curang (kunci testbench / hash)** yang masuk kategori wajib dan tidak boleh dipotong (RENCANA.md §5, §8).

## 2. Landasan Konsep

Landasan konsep diambil dari `RENCANA.md` (bukan `CONTEXT.md`), terutama:

- **§8 Timeline**: *"Minggu 5 (8 jam) — Agent B (API + penjaga baris)"*. Gate dituju: pipeline siap di-orkestrasi Minggu 6.
- **§4 Agent B - The Fixer (panggil AI)**:
  - Input: baris hasil curiga Agent A + cuplikan 5 baris ke kiri dan kanan + spesifikasi.
  - Output: kode yang diperbaiki.
  - **Penjaga:** kalau AI mengubah baris di luar daftar curiga, jawaban dibuang.
  - `temperature=0`, semua jawaban disimpan ke `results/*.json` agar bisa di-replay tanpa memakai kuota lagi.
- **§4 Agent C → feedback**: trace feedback ≤10 baris dikirim **langsung ke Agent B** (implementasi Agent C sudah selesai Minggu 4); kembali ke Agent A hanya jika Agent B gagal ≥5 iterasi (di-orkestrasi Minggu 6).
- **§5 Anti-Curang Lapis 1 (WAJIB, ±2 jam)**: hash semua berkas testbench sebelum pipeline jalan; kalau hash berubah setelah AI memperbaiki, **tolak jawabannya**.
- **§6 Model AI**: OpenCode Zen endpoint `https://opencode.ai/zen/v1/chat/completions` (OpenAI-compatible), model gratis **`big-pickle`**.
- **§9 Alasan Arsitektur**: patch surgical (kecil & terarah) berkorelasi dengan keberhasilan; lokalisasi dulu, ubah sedikit.
- **§10 Struktur Folder**: `src/agent_b_fixer.py`, `results/` untuk JSON semua panggilan API.

### Kontrak integrasi (dari Mg4, dipertahankan)

| Aspek | Spesifikasi |
|---|---|
| **Input Agent B** | `suspects` (Agent A) + kode saat ini + spec + `trace_feedback` (Agent C, iterasi ≥2) |
| **Output Agent B** | `FixResult{candidate, changed_lines, guard_ok, cached, raw_response, ...}` |
| **Arah feedback** | C → B langsung; kembali ke A hanya jika B gagal ≥5 iterasi (Mg6) |
| **Penjaga baris** | Semua baris yang berubah wajib berada di daftar suspect (±1 toleransi); di luar itu jawaban dibuang |

## 3. Ruang Lingkup Pekerjaan Minggu 5

### 3.1 Keamanan API key (tanpa hardcode)

| Langkah | Detail |
|---|---|
| File `.env` (root) | Menyimpan `ZEN_API_KEY` (nilai asli); tidak pernah di-commit |
| Update `.gitignore` | Tambah `.env`, `.env.*`, kecuali `.env.example`; plus `work/`, `__pycache__/` |
| `.env.example` | Template tanpa nilai asli, aman di-commit |
| Pembacaan key | `dotenv.load_dotenv()` + `os.environ["ZEN_API_KEY"]`; key tidak pernah dicetak/di-log/dikutip di dokumentasi |

### 3.2 Agent B — `src/agent_b_fixer.py`

| Komponen | Rincian |
|---|---|
| **1. Prompt builder** | Spec (`description` dari JSON injected) + daftar suspect dari Agent A dengan cuplikan **±5 baris konteks** + (jika ada) trace feedback ≤10 baris dari Agent C + instruksi eksplisit: "ubah HANYA baris curiga, jangan sentuh yang lain" |
| **2. API client** | SDK `openai` 2.20.0 (terpasang), base_url `https://opencode.ai/zen/v1`, model `big-pickle`, `temperature=0`, timeout wajar, error handling (rate limit / auth / timeout) |
| **3. Response parser** | Ekstrak blok kode Verilog dari respons (fenced code block `verilog/sv` atau teks mentah); normalisasi newline |
| **4. Penjaga baris (line guard)** | Unified diff kandidat vs input → semua baris berubah wajib di `suspect_lines` (±1 toleransi). Pelanggaran → **jawaban dibuang**, `guard_ok=False`, `guard_violation=[daftar baris]`, **retry maks 1×** dengan pesan pelanggaran |
| **5. Replay cache** | Hash prompt (SHA-256) → `results/fix_<hash>.json` berisi `{prompt, response, model, temperature, timestamp, usage}`. Prompt identik → load cache, **0 pemakaian kuota** |
| **6. Output** | `FixResult(candidate, changed_lines, guard_ok, guard_violation, cached, raw_response, error)` |

### 3.3 Kunci testbench (Lapis 1 anti-curang) — `tools/tb_guard.py`

- `snapshot()` → SHA-256 semua `Dataset/patched/*_test.sv` disimpan ke `results/tb_hashes.json`.
- `verify()` → hitung ulang; ada beda → return daftar file yang berubah (pipeline wajib **tolak** jawaban).
- Dipanggil sebelum dan sesudah pipeline (otentikasi pemakaian di uji Minggu 5).

### 3.4 Uji coba — `scripts/test_fixer.py`

1. **Unit line guard**: buat kandidat yang mengubah baris di luar suspect → wajib `guard_ok=False`.
2. **Unit replay**: panggil `fix()` dua kali dengan input sama → panggilan kedua `cached=True` (0 API call).
3. **E2E mini (1–2 pasangan)**: Agent A (suspects) → Agent B (API nyata, 1 panggilan) → Agent C (validasi) → catat PASS/FAIL.
4. Verifikasi `results/*.json` berisi rekaman panggilan & `tb_guard.verify()` lolos.

## 4. Deliverable Minggu 5

| File/Artefak | Deskripsi |
|---|---|
| `.env`, `.env.example`, `.gitignore` (update) | Penyamanan API key tanpa hardcode |
| `Documentation/Week 5/Rencana.md` | Rencana Minggu 5 (ini) |
| `src/agent_b_fixer.py` | Agent B: prompt builder + API Zen `big-pickle` (`temperature=0`) + penjaga baris + replay cache `results/*.json` |
| `tools/tb_guard.py` | Kunci testbench (hash) — anti-curang Lapis 1 |
| `scripts/test_fixer.py` | Uji unit (guard, cache) + E2E mini A→B→C |
| `work/*.log` | Log uji tersimpan di `work/` |
| `Documentation/Week 5/Pelaksanaan.md` | Diisi setelah pelaksanaan |

## 5. Metode Pelaksanaan

| Tahap | Aktivitas | Estimasi Jam |
|---|---|---|
| **1. Keamanan key & konfigurasi** | `.env` + `.env.example` + `.gitignore`, verifikasi pembacaan via dotenv | 0,5 |
| **2. Dokumentasi rencana** | Menulis `Documentation/Week 5/Rencana.md` | 0,5 |
| **3. Prompt builder & parser** | Susun format prompt (spec + suspect ±5 baris + trace) dan parser respons | 1,5 |
| **4. API client + replay cache** | Integrasi SDK `openai`, `temperature=0`, simpan/load `results/*.json` | 1,5 |
| **5. Penjaga baris** | Diff-based line guard + retry 1× | 1,5 |
| **6. Kunci testbench** | `tools/tb_guard.py` snapshot + verify | 1,0 |
| **7. Uji & validasi** | Unit guard/cache + E2E mini A→B→C | 1,0 |
| **8. Dokumentasi** | `Pelaksanaan.md` + konsistensi deliverable | 0,5 |
| **Total** | | **~8,0 jam** |

## 6. Target yang Ingin Dicapai

| Target | Nilai yang Dituju | Keterangan |
|---|---|---|
| **API key aman** | 0 hardcode di source | Hanya `.env` (di-gitignore) |
| **Panggilan API sukses** | ≥1 panggilan nyata ke Zen `big-pickle` | `temperature=0`, tercatat di `results/` |
| **Replay cache berfungsi** | Panggilan ke-2 = 0 kuota | Prompt hash identik → load cache |
| **Penjaga baris** | 100% edit di luar suspect ditolak | Teruji unit test |
| **E2E mini** | ≥1 pasangan bug di-fix (PASS/FAIL dicatat) | A → B → C |
| **Kunci testbench** | Hash snapshotted & verify lolos | Lapis 1 wajib terpenuhi |

## 7. Risiko & Mitigasi

| Risiko | Kemungkinan | Mitigasi |
|---|---|---|
| **Endpoint/model Zen berubah atau key ditolak** | Rendah–Sedang | Tangani error API eksplisit; siapkan fallback `base_url`/model via env (`ZEN_BASE_URL`, `ZEN_MODEL`); semua panggilan tercatat di `results/` |
| **Batas kuota / rate limit** | Sedang | Replay cache mengurangi panggilan; retry backoff sederhana |
| **Respons AI tidak ter-parse (bukan kode)** | Sedang | Parser longgar (fence + fallback teks); jika kosong → error & retry 1× |
| **Line guard terlalu ketat (fix valid dibuang)** | Sedang | Toleransi ±1 baris; trace feedback pada iterasi berikutnya menjelaskan lokasi |
| **Kebocoran key** | Rendah | Key hanya di `.env` (gitignore); tidak pernah di-print/di-commit |
| **Scope creep ke Orchestrator** | Rendah | Fokus Agent B + hash guard; loop A-B-C maks 5 iterasi & rollback = Minggu 6 |

## 8. Referensi

- `RENCANA.md` — §4 (Agent B, Agent C, Orchestrator), §5 (Anti-Curang Lapis 1), §6 (Model AI: OpenCode Zen, `big-pickle`), §8 (Timeline Mg5), §9 (Alasan Arsitektur), §10 (Struktur Folder), §12 (Glosarium: penjaga baris).
- `Documentation/Week 4/Rencana.md` + `Pelaksanaan.md` — kontrak C→B dan status Agent C.
- `src/agent_a_localizer.py` — format `Suspect` (line, signal, reason, confidence, rule).
- `src/agent_c_validator.py` — format `ValidationResult` (trace_lines ≤10) sebagai masukan iterasi lanjutan.

## Status Akhir Rencana Minggu 5

**Rencana Minggu 5 siap dilaksanakan.** Fokus: Agent B (prompt terarah + API Zen `big-pickle` `temperature=0` + penjaga baris + replay `results/*.json`), API key aman tanpa hardcode, dan kunci testbench (Lapis 1 anti-curang wajib) — sebagai bekan menuju Orchestrator (Minggu 6) dan GATE 2 (Minggu 7).
