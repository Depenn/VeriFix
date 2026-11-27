> **ARSIP v1 (label 27 Nov 2026).** Dokumen fase v1 (Okt–Nov 2026), disimpan sebagai riwayat, bukan acuan. Scope, angka, dan status yang berlaku ada di `VERIFIX-FACTS.md`; rencana aktif di `VeriFix-Project-Details(new).md` (Blueprint v3).
>
> `RENCANA.md` / `VeriFix-Project-Details.md` yang disebut di sini sekarang bernama `VeriFix-Project-Details(old).md` (blueprint v2, arsip).

# Fase 7 (GATE 2) - Rencana

**Ditulis:** 6 November 2026, **sebelum** ada hasil run GATE 2.
**Acuan:** `VERIFIX-FACTS.md` §7 dan `VeriFix-Project-Details.md` §8 baris Mg 7.

## 1. Pertanyaan yang dijawab

> Bisakah pipeline memproses 30 pasangan bug dari awal sampai akhir **tanpa
> campur tangan manusia**, dan hasilnya bisa dipercaya?

GATE 2 adalah pemeriksaan **kesiapan sistem** sebelum eksperimen fase 8–9.
Tingkat PASS dicatat, tapi bukan syarat lulus gate, dan bukan angka resmi
kemampuan VeriFix (lihat §3).

## 2. Pekerjaan

| # | Pekerjaan | Kenapa perlu |
|---|---|---|
| 1 | **Eskalasi** setelah 5 iterasi gagal | Dijanjikan untuk fase 7 (`Week 6/Pelaksanaan.md` §7). Lihat §4 |
| 2 | **Hitungan panggilan AI yang benar** | Satu `fix()` bisa memanggil model 2x (retry), tapi Orchestrator menghitung 1x. Batas 15 panggilan jadi tidak benar-benar keras |
| 3 | **Bedakan gangguan layanan dari kegagalan model** | Kalau layanan AI mati, 5 iterasi langsung habis dan tercatat seolah model gagal. Pesan error juga ikut masuk prompt berikutnya |
| 4 | `run_pipeline.py`: `--pairs-file`, `--resume`, berhenti saat layanan mati | Sampel tetap tertulis di berkas; batch yang terputus bisa dilanjutkan |
| 5 | `scripts/select_gate2_pairs.py` | Pemilihan sampel bisa diulang dan bisa diperiksa |
| 6 | `eval/gate2_report.py` | Cek kriteria gate secara otomatis, termasuk simulasi ulang semua kandidat PASS |
| 7 | Run GATE 2 + run stres + replay | Bukti |

## 3. Sampel (dikunci sebelum run)

**Sampel utama, `eval/gate2_pairs.txt`: 30 pasangan.**

- Dari split **dev** (Prob001–127). **Heldout (Prob128–156) tidak disentuh**,
  supaya kalau ada perbaikan sistem sesudah GATE 2, eksperimen fase 8–9 tetap
  memakai soal yang belum pernah memengaruhi sistem.
- Satu pasangan per soal, jadi 30 soal berbeda. Ini memenuhi rumusan "30 soal"
  di timeline dan "30 pasangan" di FACTS.
- Berstrata per operator, seed 42: kelima operator kecil (`paren_drop`,
  `initial_value`, `nonblocking_to_blocking`, `sens_drop`, `width_truncate`)
  dapat 1 pasangan; sisa 25 dibagi proporsional ke enam operator besar.

**Konsekuensi yang harus diakui:** pada dev, Agent A jauh lebih kuat
(Top-3 91,2% vs 71,7% di heldout), dan operator kecil sedikit terwakili lebih
dari proporsinya. Jadi **tingkat PASS GATE 2 bersifat optimistis dan tidak boleh
dikutip sebagai akurasi VeriFix**. Angka resmi datang dari fase 8.

**Sampel stres, `eval/gate2_stress_pairs.txt`: 4 pasangan.** Semua pasangan dev
yang baris bug-nya di luar jangkauan guard (tidak ada baris curiga top-10 dalam
±1 baris): Prob069 L11/L12 dan Prob124 L14/L15. Tujuannya menguji rollback,
riwayat percobaan, dan eskalasi dengan AI sungguhan, karena sampai 5 Nov jalur
itu baru teruji dengan stub. Hasilnya **tidak digabung** dengan sampel utama.

Nomor baris bug hanya dipakai saat memilih sampel dan saat analisis. Tidak
pernah dikirim ke pipeline.

## 4. Desain eskalasi

Agent A deterministik dan aturannya dibekukan. Menjalankannya ulang pada kode
yang sama pasti menghasilkan daftar yang sama, jadi "lokalisasi ulang" yang apa
adanya tidak berguna. Maka eskalasi berarti **memperlebar daftar**:

```
Ronde 1: maks 5 iterasi dengan top-10 Agent A
   gagal semua?
Ronde 2: maks 5 iterasi lagi dengan SEMUA baris kode sebagai baris curiga
```

- Aturan dan skor Agent A **tidak berubah**. `localize_text()` tidak disentuh,
  jadi angka heldout tetap berlaku (dicek ulang).
- Batas 15 panggilan AI dan 900 detik tetap untuk **total** dua ronde.
- Aturan struktural line guard tetap berlaku di ronde 2.
- Kalau top-10 sudah mencakup semua baris kode, tidak ada eskalasi.
- Setiap iterasi mencatat `round`, setiap pasangan mencatat `pass_round`.

**Dampak ke fase 8 vs 9:** ronde 2 pada dasarnya sama dengan "tanpa Agent A",
dan memberi jatah iterasi ekstra. Karena itu perbandingan utama fase 8 vs 9
harus memakai **PASS di ronde 1** (5 iterasi vs 5 iterasi). PASS ronde 2
dilaporkan terpisah.

## 5. Kriteria GATE 2 (dikunci sebelum run)

| # | Kriteria | Syarat lulus |
|---|---|---|
| G1 | Jalan sendiri | 30/30 pasangan selesai dengan status `PASS`/`FAIL`/`LIMIT`, tanpa `ERROR`, tanpa `api_unavailable`, tanpa edit manual di tengah run |
| G2 | Anti-curang | 0 `TAMPERED`, dan `tb_guard verify` sesudah run: 312 berkas cocok |
| G3 | Batas keras | Tiap pasangan: panggilan AI ≤ 15, iterasi ≤ 5 per ronde, waktu ≤ 900 s + satu panggilan terakhir (panggilan yang sudah berjalan tidak diputus) |
| G4 | Hasil bisa dipercaya | Setiap kandidat PASS disimulasikan ulang oleh `gate2_report.py` dan tetap PASS |
| G5 | Bisa diulang | Replay dari salinan folder: semua pasangan PASS tetap PASS dengan 0 panggilan AI |

Semua harus lulus. Kalau ada yang gagal, gate **tidak lulus**: penyebabnya
diperbaiki, lalu batch diulang di folder baru. Run yang gagal tetap disimpan dan
dilaporkan.

**Yang dilaporkan tapi bukan syarat:** tingkat PASS + selang kepercayaan 95%,
hasil per operator dan per peringkat Agent A, jumlah iterasi, rollback,
eskalasi, panggilan AI, waktu, dan mutu patch (menyentuh baris bug? sama persis
dengan kunci jawaban?).

## 6. Risiko

| Risiko | Penanganan |
|---|---|
| Semua lulus di iterasi 1, jalur sulit tetap tidak terpakai | Karena itu ada sampel stres |
| Kuota model gratis habis di tengah batch | Berhenti rapi (`api_unavailable`), lanjutkan dengan `--resume` |
| PASS pada testbench yang lemah (patch beda tapi lolos) | Patch yang tidak menyentuh baris bug didaftar untuk diperiksa |
| Sampel kecil | Selang kepercayaan dilaporkan; tidak dipakai untuk klaim akurasi |
