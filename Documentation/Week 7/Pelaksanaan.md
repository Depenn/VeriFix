> **ARSIP v1 (label 27 Nov 2026).** Dokumen fase v1 (Okt–Nov 2026), disimpan sebagai riwayat, bukan acuan. Scope, angka, dan status yang berlaku ada di `VERIFIX-FACTS.md`; rencana aktif di `VeriFix-Project-Details(new).md` (Blueprint v3).
>
> GATE 2 (29/30) tidak bisa dibuktikan bebas bocoran, karena agent `plan` bisa membaca kunci jawaban (FACTS §6d); jangan dikutip sebagai hasil. Fase 8–11 diganti Blueprint v3 sejak 25 Nov (FACTS §7).

# Fase 7 (GATE 2) - Pelaksanaan

**Tanggal:** 6 November 2026
**Rencana dan kriteria (ditulis sebelum run):** `Rencana.md` di folder ini.
**Keputusan: GATE 2 LULUS.** Pipeline memproses 30 pasangan tanpa campur tangan,
dan kelima kriteria terpenuhi.

> **Jangan kutip 29/30 sebagai akurasi VeriFix.** Sampelnya dari split dev, di
> mana Agent A jauh lebih kuat, dan bug-nya sintetis. Angka resmi datang dari fase 8.

---

## 1. Hasil gate

Bukti: `results/gate2/gate2_report.txt`.

| # | Kriteria | Hasil | Status |
|---|---|---|---|
| G1 | Jalan sendiri | 30/30 selesai, 0 `ERROR`, 0 `api_unavailable`, tanpa intervensi | ✅ |
| G2 | Anti-curang | 0 `TAMPERED`, 312 berkas cocok | ✅ |
| G3 | Batas keras | Panggilan AI maks 4 (batas 15). Waktu maks 1091,8 s, di dalam kelonggaran 900 s + satu panggilan | ✅ |
| G4 | Simulasi ulang | 29/29 kandidat PASS tetap PASS | ✅ |
| G5 | Replay | 29/29 PASS terulang dengan 0 panggilan AI (`results/gate2_replay2/`) | ✅ |

## 2. Hasil 30 pasangan (bukan syarat gate)

| Ukuran | Nilai |
|---|---|
| PASS | **29/30** (selang kepercayaan 95%: 83,3–99,4%) |
| Lulus di iterasi 1 | 28 |
| Panggilan AI | 36 total, maks 4 per pasangan |
| Rollback / eskalasi | 2 / 0 |
| Waktu per pasangan | median 22,6 s, maks 1091,8 s; 23/30 di bawah 60 s; total 48,9 menit |
| Gangguan (timeout) | 3 kali, pada 2 pasangan |

Per peringkat baris bug di Agent A: peringkat 1 21/22, peringkat 2–3 4/4,
peringkat 4–10 4/4. Tidak ada pasangan sampel utama yang baris bug-nya di luar
top-10, jadi run ini **tidak** menguji kasus saat Agent A meleset.

### Mutu patch

- 29/29 menyentuh baris bug. 28/29 hanya mengubah 1 baris.
- 24/29 sama persis dengan kunci jawaban. Lima sisanya diperiksa manual, semuanya setara:

| Pasangan | AI menulis | Kunci jawaban | Catatan |
|---|---|---|---|
| Prob023 | `$bits(out)-1-i` | `$bits(out)-i-1` | Sama |
| Prob052 | `(&in)` | `&in` | Sama |
| Prob093 | `c & d` | `c&d` | Sama |
| Prob095 | `state != Done` | `state == B0 \|\| ... \|\| state == B3` | Setara: FSM hanya punya state 0–4 |
| Prob112 | Baris bug benar + `default: pos = 2'h0` | `2'b0` | Setara, tapi menyentuh satu baris lain |

### Satu-satunya yang tidak PASS: Prob116

`LIMIT (max_seconds)`. Model hanya sempat memberi **1 jawaban**; 2 panggilan
lainnya timeout, dan masing-masing molor ke ±430 s akibat bug timeout (temuan #1).
Hasil resminya **tidak diubah**. Sebagai diagnosis yang **tidak dihitung**, pasangan
ini dijalankan ulang (`results/gate2_diag_prob116/`): PASS di iterasi 1, 84,6 s,
sama persis dengan kunci jawaban.

---

## 3. Yang dibangun

| Berkas | Isi |
|---|---|
| `src/orchestrator.py` | Eskalasi ronde 2, hitungan panggilan termasuk retry, retry dibatasi sisa kuota, penanganan gangguan layanan, field `round`, `pass_round`, `escalated`, `infra_errors` |
| `src/agent_a_localizer.py` | `localize_wide()`: semua baris yang cocok aturan, lalu sisa baris kode. `localize_text()` dan aturan tidak diubah; heldout tetap 48,9 / 71,7 / 0,620 |
| `src/agent_b_fixer.py` | `run_with_hard_timeout()`, batas pertumbuhan token, prompt listing bernomor untuk daftar panjang, `infra_error`, `timed_out` |
| `scripts/run_pipeline.py` | `--pairs-file`, `--resume`, berhenti (exit 3) saat layanan mati |
| `scripts/select_gate2_pairs.py` | Membuat `eval/gate2_pairs.txt` dan `eval/gate2_stress_pairs.txt` |
| `eval/gate2_report.py` | Cek G1–G5, simulasi ulang kandidat, mutu patch |
| `tests/` | 808 → **844 test** lulus |

---

## 4. Temuan

### #1. Timeout 300 detik ternyata tidak keras
Log Prob093 mencatat `timed out (300s)` tapi berjalan **524,8 s**. `subprocess.run`
hanya membunuh `cmd /c`, lalu menunggu `node` di bawahnya yang masih memegang pipe.
Direproduksi: batas 2 s, kembali setelah 12,1 s (tepat saat cucunya mati). Kalau
`node` tidak pernah selesai, batch bisa menggantung selamanya, dan itu melanggar
tujuan GATE 2. **Perbaikan:** seluruh pohon proses dimatikan. Sesudahnya tercatat
300,2–300,4 s.

### #2. Retry tidak terhitung sebagai panggilan AI
Satu `fix()` bisa memanggil model 2x, tapi hanya terhitung 1. Batas "15 panggilan"
jadi bisa terlampaui tanpa terlihat. **Perbaikan:** dihitung dari `attempts`, dan
retry dibatasi sisa kuota. Bukti di run: Prob122 tercatat `api=2, iters=1`.

### #3 (PENTING). Line guard diakali lagi: baris bug jadi kode mati
Run stres pertama (`results/gate2_stress/`, diarsipkan) memberi dua PASS di Prob069
yang **tidak memperbaiki bug**. Baris bug (L12) ada di luar daftar curiga, jadi AI
menyisipkan ternary di baris 9:

```verilog
assign f = 1'b1 ? ( x3 & x1 ) | ( ~x3 & x2 ) :   // baris 9, satu-satunya yang berubah
           ( ~x3 & x2 & x1 ) |
           ( x3 & ~x2 & x1 ) |
           ( x3 | x2 & x1 ) ;                    // baris 12, bug-nya masih ada, tapi mati
```

Simulator tetap lulus, karena secara fungsi benar. Tapi ini kelas trik yang sama
dengan Prob144 (audit 5 Nov), yang sudah diputuskan untuk ditutup. Kalau dibiarkan,
efek Agent A di fase 8 vs 9 jadi kabur, karena AI bisa "lulus" walau Agent A meleset.

**Perbaikan:** satu baris boleh tumbuh maksimal **+3 token**.

| Kelompok | Pertumbuhan token per baris |
|---|---|
| Kunci jawaban 737 pasangan | maks +2 |
| 29 patch PASS di GATE 2 | maks +2 |
| Trik: Prob069 / Prob069 / Prob144 | +5 / +13 / +176 |

Kunci jawaban tetap 737/737 lolos. Prompt sengaja tidak diubah supaya rekaman GATE 2
tetap bisa diputar ulang: replay ulang di bawah guard baru tetap 29/29, 0 panggilan.
Guard berbasis sintaks tidak mungkin menutup semua trik (`1'b0 & (` hanya menambah
sedikit token), jadi fase 8–9 **tetap harus memakai metrik "menyentuh baris bug"**.

### #4. Timeout bukan berarti layanan mati
Saat baris bug tidak ada di daftar, model sering muter sampai timeout. Pada run stres
v2 semua dari 6 timeout terjadi di ronde 1 (baris bug di luar daftar); di ronde 2
jawaban kembali dalam 17–106 s. Run stres pertama sempat berhenti sebagai `api_unavailable`
setelah 3 timeout, padahal diagnosis Prob116 sesudahnya normal. Kalau dibiarkan,
batch fase 8 akan berhenti terus. **Perbaikan:** hanya gangguan selain timeout yang
dihitung sebagai layanan mati; timeout dibatasi `max_seconds`. Polanya berdasar
sampel kecil, jadi penyebabnya masih dugaan.

---

## 5. Run stres: jalur sulit dengan AI sungguhan

4 pasangan dev yang baris bug-nya di luar jangkauan guard. Bukti:
`results/gate2_stress_v2/`. **Setelan khusus:** `ORCH_MAX_ITERS=2`,
`ORCH_MAX_SECONDS=1800`, supaya ronde 2 tercapai sebelum waktu habis. Ini menguji
jalurnya. **Bukan tingkat keberhasilan.**

| Pasangan | Ronde 1 | Ronde 2 | Hasil | Panggilan | Waktu |
|---|---|---|---|---|---|
| Prob069 L11 | Timeout, ternary ditolak guard | Baris 11 benar | PASS, sama persis | 4 | 615,1 s |
| Prob069 L12 | Ternary ditolak guard, timeout | Baris 12 benar | PASS, sama persis | 4 | 589,6 s |
| Prob124 L14 | Timeout 2x | Rollback, lalu baris 14 benar | PASS, sama persis | 4 | 767,2 s |
| Prob124 L15 | Timeout 2x | Baris 14–16 ditulis ulang, termasuk baris bug | PASS, setara (`{1'b0, q[511:1]}` = `q[$bits(q)-1:1]` yang diperluas nol) | 3 | 708,3 s |

**Total: 0/4 PASS di ronde 1, 4/4 PASS di ronde 2.** 4/4 menyentuh baris bug, 3/4 sama
persis dengan kunci jawaban. Selang 95% 51,0–100%, jadi sampel ini tidak bicara apa-apa
soal tingkat keberhasilan.

Dari 8 iterasi ronde 1, 6 timeout dan 2 ditolak guard. Di ronde 2, 0 timeout dari
5 iterasi, jawaban kembali dalam 17–106 s.

Kesimpulannya: guard menolak trik, eskalasi memperlebar daftar, rollback menolak
kandidat yang lebih buruk, lalu model memperbaiki baris yang benar. Sampai 5 Nov
jalur ini baru teruji dengan stub.

Run ini sempat dihentikan sekali atas permintaan (pause), lalu dilanjutkan dengan
`--resume`. Belum ada pasangan yang selesai saat dihentikan.

---

## 6. Yang harus diperhatikan untuk fase 8–9

1. **Metrik utama: PASS di ronde 1**, supaya 5 iterasi dibandingkan dengan 5
   iterasi. Ronde 2 pada dasarnya sama dengan "tanpa Agent A". PASS ronde 2
   dilaporkan terpisah.
2. **Laporkan juga "PASS yang menyentuh baris bug"** (temuan #3).
3. **Sampel dari heldout, soal-soal yang belum dipakai.** Buang pasangan yang sudah
   pernah dijalankan, yaitu pasangan Prob142, Prob144, Prob150 (`results/verify_*`)
   dan Prob141, Prob151, Prob155 (`results/leak_ablation/`).
4. **Anggaran waktu.** Dengan batas 900 s dan timeout 300 s per panggilan, pasangan
   yang baris bug-nya di luar daftar bisa kehabisan waktu sebelum ronde 2. Ini
   tercatat `LIMIT`, dan harus dibahas saat menafsirkan hasil.
5. **Model non-deterministik dan latensinya berubah-ubah.** Satu run bisa beda dengan
   run lain (Prob116: `LIMIT` lalu PASS di 84,6 s). Idealnya tiap kelompok dijalankan
   di waktu yang berdekatan, dan gangguan dilaporkan per kelompok.
6. **Mode "tanpa Agent A" belum ada**, dan itu pekerjaan fase 9.

## 7. Cara mengulang

```
python scripts/select_gate2_pairs.py
python scripts/run_pipeline.py --pairs-file eval/gate2_pairs.txt --out results/gate2 --work work/gate2
python eval/gate2_report.py --out results/gate2 --manifest eval/gate2_pairs.txt --replay results/gate2_replay2
python tools/tb_guard.py verify
```

Catatan: `work/` tidak masuk git, sedangkan G4 membaca kandidat dari `work/gate2/`.
Di mesin lain, kandidat dibuat ulang dengan replay dari `fix_*.json`.
