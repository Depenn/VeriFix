> **ARSIP v1 (label 27 Nov 2026).** Dokumen fase v1 (Okt–Nov 2026), disimpan sebagai riwayat, bukan acuan. Scope, angka, dan status yang berlaku ada di `VERIFIX-FACTS.md`; rencana aktif di `VeriFix-Project-Details(new).md` (Blueprint v3).
>
> **Klaim isolasi di sini tidak berlaku.** Agent `plan` ternyata memberi model tool `shell`, `read`, `grep`, `webfetch`, sesi bisa berjalan di repo, dan model terbukti membaca kunci jawaban (audit 6 Nov, FACTS §6d). Run v3 hanya memakai backend `http`.
>
> `RENCANA.md` / `VeriFix-Project-Details.md` yang disebut di sini sekarang bernama `VeriFix-Project-Details(old).md` (blueprint v2, arsip).

# Week 5 - Pelaksanaan

**Periode**: Minggu 5  
**Status**: Selesai  
**Tanggal Pelaksanaan**: 12 Oktober 2026

## Ringkasan

Agent B (The Fixer) tuntas dan **tervalidasi end-to-end (A→B→C) pada 1 pasangan bug** (`Prob012_xnorgate__logic_invert__L8`), dengan hasil **PASS** melalui testbench reference. Sesuai `RENCANA.md` §8, minggu ini juga menutup **Lapis 1 anti-curang (kunci testbench)**.

Temuan paling penting: **endpoint Zen gratis tidak bisa dipakai lewat API key dari skrip luar**. Model `big-pickle` hanya boleh dipanggil "dari dalam OpenCode", sehingga Agent B memakai backend **CLI (`opencode run`)**, bukan HTTP openai SDK seperti yang tertulis di rencana. Tiga bug nyata pada `agent_b_fixer.py` juga ditemukan saat pengujian dan diperbaiki (lihat §6).

## 1. Keamanan API key & konfigurasi

| Item | Status |
|---|---|
| `.env` (root) berisi `ZEN_API_KEY` | Ada, terbaca via `load_dotenv()` |
| `.gitignore` menutup `.env`, `.env.*`, `work/`, `__pycache__/` | Ada (`git check-ignore .env` → terabaikan) |
| `.env.example` (template tanpa nilai) | Ada |
| Key tidak pernah di-print/di-log/dikutip | Terpenuhi |

## 2. Agent B (`src/agent_b_fixer.py`)

| Komponen | Realisasi |
|---|---|
| **Prompt builder** | Spec + kode lengkap + daftar suspect dengan cuplikan ±5 baris + (opsional) trace feedback ≤10 baris. Instruksi tegas: ubah HANYA baris suspect, dan **wajib mengubah minimal satu** baris suspect. |
| **API client** | Dua backend: `http` (SDK `openai` → Zen) dan `cli` (`opencode run`). **Default: `cli`**, agent bawaan `plan` (read-only). **Auto-cleanup session**: `sessionID` diambil dari event `step_start`, lalu `opencode session delete <id>` setelah respons selesai dibaca (best-effort) supaya riwayat OpenCode tidak menumpuk session tiap run. |
| **Response parser** | Ekstraksi blok ```verilog/```sv/```systemverilog; fallback teks mentah bila memuat `module`. |
| **Penjaga baris** | Unified diff; semua baris berubah wajib ∈ `suspect_lines` (±1). Pelanggaran → jawaban dibuang + retry 1× dengan pesan. **No-op** (kode tak berubah) juga ditolak + retry. |
| **Replay cache** | SHA-256 atas `{backend, agent, model, temperature, messages}` → `results/fix_<hash>.json`. Prompt identik → 0 kuota. |
| **Output** | `FixResult(candidate, changed_lines, guard_ok, guard_violation, cached, raw_response, attempts, cache_key, error)` |

## 3. Kunci testbench (`tools/tb_guard.py`) — Lapis 1 anti-curang

- `snapshot()` → SHA-256 **156** berkas `Dataset/patched/*_test.sv` → `results/tb_hashes.json`.
- `verify()` → hitung ulang; beda → daftar berkas berubah (return code 1).
- **Demo tamper**: menyisipkan komentar ke `Prob001_zero_test.sv` → `verify` mendeteksi `(modified)`; berkas dikembalikan byte-exact → `verify` bersih. Terbukti bekerja.

## 4. Perbandingan backend: HTTP (Zen) vs CLI

Sesuai keputusan minggu ini, kedua backend diuji pada pasangan yang sama (`scripts/compare_backends.py`):

| Backend | Error | guard_ok | Status Agent C | Waktu | Replay cached |
|---|---|---|---|---|---|
| **http** | `400 ... Model is unavailable` | False | — | 1,9 s | — |
| **cli** | — | **True** | **PASS** | 4,6 s | **True** |

Uji langsung endpoint Zen dengan `ZEN_API_KEY`:

- `model="big-pickle"` → **403 `FreeTierError`: "OpenCode's free tier can only be used from within OpenCode"**
- `model="opencode/big-pickle"` → 400 `Model is unavailable`

**Kesimpulan**: jalur HTTP ke Zen tidak bisa dipakai untuk model gratis dari skrip luar. Backend **CLI** (`opencode run`) adalah satu-satunya jalan gratis ke `big-pickle`, dan itulah yang dipakai.

## 5. Uji coba & hasil

Unit (tanpa API):

| Uji | Hasil |
|---|---|
| line guard: edit hanya baris suspect | PASS |
| line guard: edit di luar suspect | REJECTED `[3]` |
| line guard: menyisipkan baris curang | REJECTED `[6, 7]` |
| parse: ekstraksi fenced block | OK |
| line guard: artefak baris kosong batas | lolos (tidak false-positive) |

E2E mini `Prob012_xnorgate__logic_invert__L8`:

```
Agent A suspects: [(8, 'NEG_RHS', 0.91), (8, 'ASSIGN', 0.70)]
Agent B (call 1): guard_ok=True cached=False attempts=1 changed=[8] viol=[] err=None
Agent C: PASS mismatch=False reason=ok trace=[]
Agent B (call 2, replay): cached=True
results/ recordings: 1 file
tb_guard final verify: all testbench hashes match
E2E RESULT: PASS
```

Log: `work/fixer_e2e_cli.log`, `work/compare_backends.log`, `work/tb_guard_tamper.log`.

## 6. Temuan & perbaikan (bug nyata yang ditangkap saat uji)

1. **Prompt panjang tak muat di command line Windows.** `opencode run` dipanggil dengan prompt sebagai argumen → `rc=1: The command line is too long`. **Fix**: prompt dikirim lewat **stdin** (`subprocess.run(..., input=prompt)`).
2. **`parse_code().strip()` memicu false-positive line guard.** `.strip()` membuang baris kosong awal/akhir, sehingga diff melihat baris batas "berubah" dan **menolak perbaikan yang benar** (changed `[1, 8, 11]`, violation `[1, 11]`). **Fix**: `line_guard` menormalisasi spasi ekor dan baris kosong awal/akhir sebelum diff, lalu memetakan nomor baris kembali ke berkas asli.
3. **No-op lolos secara hampa.** Model kadang mengembalikan berkas **tanpa perubahan**; `changed=[]` membuat guard lolos (`viol=[]`) padahal bug tak diperbaiki (Agent C → FAIL). **Fix**: no-op dideteksi, ditolak, dan di-retry dengan pesan tegas; no-op tidak disimpan ke cache.
4. **Agent kustom tidak boleh memakai free tier.** Agent buatan sendiri (`.opencode/agents/*.md`) → `403 FreeTierError`. Hanya agent bawaan (`plan`, `build`) yang boleh. Dipakai `plan` (read-only).
5. **Isolasi proses.** Agent dalam dijalankan dengan `cwd` di direktori scratch **di luar repo**, dan prompt bersifat mandiri (self-contained), sehingga model tidak mungkin (dan tidak perlu) menyentuh berkas proyek.
6. **Session OpenCode menumpuk.** Setiap panggilan `opencode run` membuat session baru di daftar session OpenCode (22 session tersisa dari pengujian). **Fix**: session dihapus otomatis di akhir `_call_cli` (`session delete` best-effort), dan 22 session lama dibersihkan sekali waktu lewat `opencode session delete` (session user aktif **tidak** disentuh).
7. **Rekaman diperkaya.** Cache key kini memuat `backend` + `agent`; `results/fix_*.json` menyimpan `backend`, `agent`, `messages` (prompt), `response`, `model`, `temperature`, `timestamp` untuk audit/replay.

## 7. Deliverable Minggu 5

| File/Artefak | Keterangan |
|---|---|
| `.env`, `.env.example`, `.gitignore` | Penyamanan API key (tanpa hardcode) |
| `src/agent_b_fixer.py` | Agent B: prompt builder + API (http/cli) + penjaga baris + no-op guard + replay cache |
| `tools/tb_guard.py` | Kunci testbench (hash) — Lapis 1 anti-curang |
| `scripts/test_fixer.py` | Unit guard/parse + E2E mini A→B→C |
| `scripts/compare_backends.py` | Perbandingan backend HTTP vs CLI (baru) |
| `results/fix_*.json`, `results/tb_hashes.json` | Rekaman panggilan + hash testbench |
| `work/*.log` | Log pengujian |
| `Documentation/Week 5/Pelaksanaan.md` | Dokumen ini |

## 8. Batasan & catatan

1. **`temperature=0` tidak bisa dipaksa lewat backend CLI.** `opencode run` tidak punya flag temperature, dan overlay `request` per-agent pada OpenCode V2 belum dikirim ke model. Backend HTTP sudah di-set `temperature=0` tetapi terblokir free tier. Ini batasan yang perlu dicatat di laporan.
2. **`usage` token tidak terekam di backend CLI** (event `step_finish` tidak memuat token), sehingga `usage=None` pada rekaman CLI.
3. **Model gratis non-deterministik.** Pada percobaan berbeda, `big-pickle` kadang menjawab kode benar, kadang no-op, kadang tanpa blok kode. Penjaga no-op + retry meredam ini, dan Agent C tetap menjadi penentu akhir (PASS/FAIL).
4. **Arah feedback** tetap C→B; kembali ke Agent A hanya bila B gagal ≥5 iterasi (diimplementasikan di Orchestrator Minggu 6).

## Status Akhir

**Minggu 5 SELESAI.** Agent B berfungsi end-to-end (A→B→C PASS pada 1 pasangan), penjaga baris + replay cache teruji, dan kunci testbench (Lapis 1, wajib) terbukti mendeteksi tamper. Backend yang dipakai: **CLI `opencode run` + agent `plan`** (HTTP Zen terblokir free tier). Siap melanjutkan ke **Minggu 6 — Orchestrator + rollback + batas keras**.
