> **ARSIP v1 (label 27 Nov 2026).** Dokumen fase v1 (Okt–Nov 2026), disimpan sebagai riwayat, bukan acuan. Scope, angka, dan status yang berlaku ada di `VERIFIX-FACTS.md`; rencana aktif di `VeriFix-Project-Details(new).md` (Blueprint v3).
>
> Fase 8 dijeda 6 Nov (34/40) lalu diganti Blueprint v3 sejak 25 Nov. Hasil `results/phase8/` jangan dikutip dan jangan di-`--resume` (FACTS §6d, §7). **K1–K5 di sini = label keputusan, bukan kondisi v3 K0–K4.**

# Fase 8 (Eksperimen utama) - Rencana

**Ditulis:** 6 November 2026, **sebelum** ada hasil run fase 8.
**Acuan:** `VERIFIX-FACTS.md` §7 dan `Documentation/Week 7/Pelaksanaan.md` §6.
**Status:** dikunci 6 November 2026, keputusan K1–K5 sudah diambil (§8), sebelum run dimulai.

## 1. Pertanyaan yang dijawab

> Kalau Agent A menunjuk baris curiga, seberapa sering AI berhasil memperbaiki bug
> pada soal yang tidak dipakai untuk menyusun aturan Agent A?

Fase 8 menghasilkan angka resmi kelompok "dengan Agent A". Pertanyaan riset
("apakah menunjuk lokasi dulu membuat AI lebih sering berhasil?") baru terjawab
setelah dibandingkan dengan fase 9 pada pasangan yang sama. **Angka fase 8 sendirian
bukan bukti bahwa Agent A berguna.**

## 2. Sistem yang diuji (dibekukan)

Sistem yang sama dengan yang lulus GATE 2. Tidak ada perubahan di `src/` untuk fase 8.

| Komponen | Setelan |
|---|---|
| Agent A | Aturan dibekukan 2 Nov, top-10 |
| Agent B | `opencode/big-pickle`, prompt tidak diubah |
| Guard | Sama dengan GATE 2, maks +3 token per baris |
| Batas per pasangan | 5 iterasi per ronde, maks 2 ronde, total 900 s, total 15 panggilan AI, 300 s per panggilan |

## 3. Sampel (`eval/phase8_pairs.txt`)

Dibuat `scripts/select_phase8_pairs.py`, seed 42. **Fase 9 wajib memakai berkas yang sama.**

- **Pool:** heldout (Prob128–156, 272 pasangan) dikurangi 6 pasangan yang sudah pernah
  dijalankan dengan AI, jadi 266 pasangan dari 29 soal.
- **40 pasangan, maks 2 per soal.** Hasilnya mencakup 29 soal: 18 soal dengan 1 pasangan
  dan 11 soal dengan 2 pasangan. Aturan "1 pasangan per soal" milik GATE 2 tidak mungkin
  dipakai, karena heldout hanya punya 29 soal.
- **Berstrata per operator:** tiap operator minimal 1 kursi, sisanya proporsional.

| Operator | Pasangan di pool | Kursi |
|---|---|---|
| `if_negate` | 67 | 10 |
| `cmp_flip` | 57 | 8 |
| `logic_invert` | 54 | 8 |
| `case_value` | 31 | 5 |
| `posedge_to_negedge` | 25 | 4 |
| `op_swap` | 23 | 3 |
| `width_truncate` | 5 | 1 |
| `nonblocking_to_blocking` | 4 | 1 |

Pemilihan hanya melihat nama soal dan operator, tidak melihat peringkat Agent A atau
hasil model. Ini dikunci oleh tes di `tests/test_phase8.py`.

### Keputusan: yang dibuang pasangannya, bukan seluruh soalnya

| Pilihan | Pool | `op_swap` | `cmp_flip` |
|---|---|---|---|
| Buang 6 pasangan bekas run (**dipakai**) | 266 pasangan, 29 soal | 23 dari 25 | 57 dari 59 |
| Buang seluruh 6 soal | 170 pasangan, 23 soal | 6 dari 25 | 28 dari 59 |

Membuang seluruh soal menghilangkan sebagian besar dua operator yang paling lemah bagi
Agent A, ditambah Prob142, Prob144, dan Prob150 yang dulu dipilih justru karena sulit
bagi Agent A. Sampelnya jadi lebih mudah secara sistematis. Sebaliknya, risiko dari
mempertahankan pasangan lain di soal yang sama kecil: model tidak punya ingatan antar-run,
replay cache terpisah per folder, dan perubahan guard akibat Prob144 berlaku untuk kelas
trik, bukan untuk soal itu.

Risiko yang tersisa: 9 kursi sampel berasal dari 6 soal yang sudah pernah dilihat. Laporan
akhir menyebutkan ini.

### Keterbukaan soal sampel

Sampel sempat dibuat dua kali sebelum dikunci. Versi pertama punya bug alokasi
(`width_truncate` dapat 2 kursi walau kuotanya 0,75). Bug diperbaiki, seed tidak diganti,
dan hasilnya diterima apa adanya.

Peringkat Agent A pada sampel, dihitung **sesudah** pemilihan dan hanya untuk keterbukaan:

| Kelompok | N | Top-1 | Top-3 | Top-10 |
|---|---|---|---|---|
| Heldout resmi | 272 | 48,9% | 71,7% | 89,7% |
| Pool | 266 | 49,2% | 72,6% | 89,8% |
| **Sampel** | 40 | 52,5% | 75,0% | **97,5%** |

**Konsekuensinya:** hanya 1 dari 40 pasangan yang baris bug-nya di luar top-10, padahal
secara proporsional sekitar 4. Peluang murni kebetulannya sekitar 7,5% kalau pasangan
dianggap independen. Sampel ini jadi lebih menguntungkan Agent A daripada heldout secara
utuh, dan hampir tidak menguji kasus saat Agent A meleset. Karena itu ada kelompok sekunder.

### Kelompok sekunder: Agent A meleset (`eval/phase8_miss_pairs.txt`, keputusan K1)

Dibuat `scripts/select_phase8_miss_pairs.py`, seed 42, dari 26 pasangan heldout yang baris
bug-nya di luar top-10, tanpa pasangan bekas run dan tanpa sampel utama. Diambil 10 pasangan,
maks 2 per soal, berstrata per operator: 5 `op_swap`, 4 `cmp_flip`, 1 `case_value`.

- **Kelompok ini tidak pernah digabung dengan sampel utama.** Anggotanya dipilih berdasarkan
  keluaran Agent A di heldout (atas persetujuan khusus), sehingga tidak mewakili heldout dan
  tidak boleh dipakai sebagai tingkat keberhasilan VeriFix.
- Tujuannya hanya menjawab: apa yang terjadi saat Agent A meleset? Dengan N=10 jawabannya
  bersifat deskriptif.
- Seluruh 10 pasangan berasal dari 6 soal, jadi kesimpulannya terbatas pada soal-soal itu.
- N=10 dipilih karena tiap pasangan bisa memakan 15 menit atau lebih.
- Fase 9 menjalankan kelompok yang sama supaya bisa dibandingkan berpasangan.

## 4. Metrik (dikunci sebelum run)

**Metrik utama**

| # | Metrik | Definisi |
|---|---|---|
| M1 | PASS di ronde 1 | `status = PASS` dan `pass_round = 1` |
| M2 | PASS ronde 1 yang menyentuh baris bug | M1, dan patch mengubah baris bug menurut kunci jawaban |

Setiap kegagalan masuk penyebut, termasuk `LIMIT` dan pasangan tanpa rekaman. Tidak ada
pasangan yang dibuang dari perhitungan.

Selang 95% dilaporkan dua kali: Wilson, dan bootstrap per soal. Pasangan dari soal yang
sama tidak independen, sehingga Wilson saja terlalu sempit.

**Metrik sekunder, tidak digabung dengan metrik utama**

- PASS di ronde 2 dan PASS total.
- PASS menyentuh baris bug, sama persis dengan kunci jawaban, dan mengubah 1 baris.
- M1 dan M2 per operator, per peringkat Agent A, dan per jangkauan guard.
- M1 dan M2 menurut "statement bug ditunjuk Agent A?" (keputusan K4). Ada baris curiga top-10
  di statement yang sama dengan baris bug? Contoh: di Prob069 baris 9–12 adalah satu `assign`.
  Ini kolom analisis di `eval/statements.py`; keluaran Agent A tidak berubah, dan angka resmi
  Agent A tetap berbasis baris. Detektornya berbasis token, bukan parser penuh.
- Panggilan AI, iterasi, rollback, eskalasi, timeout per ronde, `LIMIT` sebelum ronde 2, dan waktu.

**Pemeriksaan manual**

- PASS yang tidak menyentuh baris bug diperiksa per kasus: apakah setara secara fungsi, atau
  trik penetralan? Kasus ini **tidak** otomatis dihitung bukti, dan **tidak** otomatis dibuang.
  M2 tetap memakai definisi mekanisnya; hasil pemeriksaan dilaporkan di sampingnya.
- PASS yang menyentuh baris bug tapi beda dari kunci jawaban juga diperiksa, seperti di GATE 2.

Target `VERIFIX-FACTS.md` §8 (30–50%) hanya menjadi pembanding. Tidak ada ambang lulus,
karena fase 8 mengukur, bukan menguji kelayakan.

## 5. Cek validitas run

Sama dengan G1–G5 GATE 2, dan diperiksa otomatis oleh `eval/phase8_report.py`.

| # | Cek | Syarat |
|---|---|---|
| V1 | Jalan sendiri | 40/40 berstatus `PASS`/`FAIL`/`LIMIT`, tanpa `ERROR`, tanpa `api_unavailable` |
| V2 | Anti-curang | 0 `TAMPERED`, `tb_guard verify` cocok |
| V3 | Batas keras | Panggilan ≤ 15, iterasi ≤ 5 per ronde, waktu ≤ 900 s + kelonggaran panggilan terakhir |
| V4 | Simulasi ulang | Semua kandidat PASS tetap PASS |
| V5 | Replay | Semua PASS terulang dengan 0 panggilan AI |

**Aturan run**

1. Run resmi hanya sekali, di folder baru `results/phase8`.
2. Gangguan layanan dilanjutkan dengan `--resume`. Hanya `ERROR` dan `api_unavailable` yang boleh
   diulang, dan keduanya dilaporkan.
3. Pasangan yang berakhir `FAIL` atau `LIMIT` **tidak boleh** diulang untuk mencari hasil lebih baik.
4. Kalau V1–V5 gagal karena bug sistem, penyebabnya diperbaiki dan batch diulang di folder baru.
   Run yang gagal tetap disimpan dan dilaporkan.
5. Sesudah run, aturan Agent A dan prompt Agent B tidak boleh disetel berdasarkan hasilnya.

```
python scripts/run_pipeline.py --pairs-file eval/phase8_pairs.txt --out results/phase8 --work work/phase8
# Replay: salin results/phase8 ke results/phase8_replay, lalu jalankan dari salinan
python scripts/run_pipeline.py --pairs-file eval/phase8_pairs.txt --out results/phase8_replay --work work/phase8_replay
python eval/phase8_report.py --out results/phase8 --manifest eval/phase8_pairs.txt --replay results/phase8_replay
python tools/tb_guard.py verify
```

Kelompok sekunder memakai perintah yang sama dengan `eval/phase8_miss_pairs.txt` dan folder
`results/phase8_miss`. Cek V1–V5 berlaku juga. Laporan dibuat dengan `--title` yang menyebut
kelompok sekunder.

**Diagnosis yang tidak dihitung (keputusan K2).** Pasangan yang berakhir `LIMIT (max_seconds)`
boleh dijalankan ulang dengan `ORCH_MAX_SECONDS=1800` di folder `results/phase8_diag`. Hasilnya
hanya dipakai untuk memahami ronde 2, dan tidak mengubah hasil resmi, sama seperti Prob116 di GATE 2.

## 6. Kontrak dengan fase 9

Ditulis sekarang supaya perbandingan tidak dirancang sesudah angka fase 8 terlihat.

| Hal | Aturan fase 9 |
|---|---|
| Sampel | `eval/phase8_pairs.txt`, tanpa perubahan |
| Model, guard, batas | Sama: 5 iterasi, 900 s, 15 panggilan, satu ronde (`ORCH_ESCALATE=0`) |
| Baris curiga | Semua baris kode, urut nomor baris |
| Waktu run | Sedekat mungkin dengan fase 8, karena latensi model berubah-ubah |
| Perbandingan utama | M1 dan M2 fase 8 vs 9, **berpasangan per pasangan bug** (uji McNemar), memakai `phase8_detail.csv` |

Mode "tanpa Agent A" sudah dibuat **sebelum** run fase 8 (keputusan K5), lewat
`python scripts/run_pipeline.py --no-agent-a`. Mode ini menghindari tiga jebakan:

1. **`localize_wide()` tidak netral**, karena baris yang cocok aturan Agent A ditaruh di depan
   dengan skornya. Mode ini memakai `body_code_lines()` saja, dan Agent A tidak dipanggil sama sekali.
2. **Teks prompt eskalasi tidak cocok.** "A narrower suspect list did not lead to a fix" keliru
   untuk fase 9, karena tidak pernah ada daftar yang lebih sempit. Mode ini memakai teks netral.
3. **Modul pendek masuk cabang prompt lain.** Daftar ≤10 baris biasanya memakai cuplikan yang
   menampilkan `rule` dan `confidence`. Mode ini memakai satu listing bernomor untuk semua
   panjang modul.

Prompt mode biasa (fase 8) tidak berubah; rekaman GATE 2 tetap terulang tanpa panggilan AI.
Di mode ini, seluruh baris bug 737 pasangan terjangkau dan kunci jawabannya lolos guard, jadi
tidak ada pasangan yang mustahil berhasil dari awal.

Perbedaan yang memang bagian dari perlakuan: kelompok fase 8 diberi tahu bahwa baris curiga
"definitely contain the bug", yang keliru saat Agent A meleset. Ini tidak diubah, tapi dibahas
saat menafsirkan hasil.

## 7. Risiko

| Risiko | Penanganan |
|---|---|
| Timeout saat Agent A meleset. Tiga timeout saja sudah menghabiskan 900 s, jadi pasangan itu berakhir `LIMIT` di iterasi 3, sebelum ronde 2 | Dihitung gagal pada M1 dan M2, dengan batas waktu yang sama di fase 9. `LIMIT` sebelum ronde 2 dilaporkan terpisah. PASS ronde 2 kemungkinan lebih rendah dari kemampuan sebenarnya, dan laporan menyebutkan itu |
| Model non-deterministik | Sampel berpasangan, run sekali, replay untuk memeriksa rekaman |
| Layanan gratis terganggu atau kuota habis | Batch berhenti rapi (exit 3), lanjutkan dengan `--resume` |
| Testbench lemah (patch salah tetap lolos) | M2 dan pemeriksaan manual |
| Sampel kecil | Selang kepercayaan dilaporkan. Dengan N=40, perbedaan kecil antara fase 8 dan 9 tidak akan terdeteksi |
| Generalisasi | Bug sintetis, hanya 8 operator yang ada di heldout, modul kecil. Hasil tidak berlaku untuk bug nyata |

## 8. Keputusan (disetujui 6 November 2026, sebelum run)

| # | Masalah | Keputusan |
|---|---|---|
| K1 | Sampel hanya punya 1/40 baris bug di luar top-10 | 40 pasangan tetap jadi metrik utama. Ditambah kelompok sekunder 10 pasangan Agent A meleset, dilaporkan terpisah (§3). Memakai peringkat heldout untuk memilih, dengan persetujuan khusus |
| K2 | Anggaran waktu | Tetap 900 s. Metrik utamanya ronde 1, dan sistem ini yang lulus GATE 2. Pasangan `LIMIT` boleh dijalankan ulang dengan 1800 s sebagai diagnosis yang tidak dihitung (§5) |
| K3 | Aturan +3 token di prompt sistem | Tidak ditulis. Mengubah prompt berarti sistemnya bukan lagi yang lulus GATE 2. Penolakan guard sudah memberi tahu model lewat retry |
| K4 | Kolom "statement bug ditunjuk Agent A?" (temuan Prob069) | Ditambahkan sebagai analisis sekunder, tanpa mengubah keluaran Agent A (§4) |
| K5 | Kapan mode "tanpa Agent A" dibuat | Sebelum run fase 8, supaya kedua kelompok bisa dijalankan berdekatan (§6) |
