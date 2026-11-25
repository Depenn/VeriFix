# F1: Eksperimen nol

Ditulis 25 November 2026, **sebelum panggilan model pertama**. Acuan: Blueprint v3 §6–§7 (`VeriFix-Project-Details(new).md`).

## Pertanyaan

Di modul ±400 baris, seberapa besar tingkat perbaikan naik kalau Agent B diberi tahu lokasi bug (K4), dibanding tanpa lokasi (K1)? Dan di modul pendek, apakah soal bisa diselesaikan dari spec saja tanpa melihat kode rusak (K0)?

## Kondisi

| Kode | Yang diterima Agent B | Tier |
|---|---|---|
| K0 `regen` | Spec saja. Setelah percobaan pertama: modul terbaiknya sendiri + umpan balik simulator | S saja |
| K1 `tanpa-lok` | Spec + listing bernomor seluruh modul + umpan balik simulator. Semua baris boleh diedit | S, X400 |
| K4 `orakel` | Sama persis dengan K1, ditambah satu kalimat: "the bug is inside lines a-b", dan hanya baris itu yang boleh diedit | S, X400 |

Prompt K1 dan K4 hanya beda di kalimat lokasi itu, jadi panjang prompt keduanya praktis sama.

## Perubahan dari Blueprint v3 (dicatat sebelum run)

1. **K0 hanya di Tier S.** Di DGX, menulis ulang modul 400 baris (±4.000 token keluar) butuh ±25 menit, jauh di atas batas 300 s per panggilan (FACTS §6d).
2. **Tier X memakai nama netral + campur** (keputusan user 25 Nov). Awalan per sub-modul di blueprint §5.2 membuat petunjuk "Output 'u07_out' has N mismatches" langsung menunjuk blok bug di semua kondisi. Sekarang:
   - semua nama diganti `n###`;
   - deklarasi dikumpulkan di atas;
   - statement antar-sub-modul dicampur;
   - input disambung ke output sub-modul lain dengan peluang 0,5 (`X-rangkai` jadi bawaan).
3. **Potongan K4 = seluruh item** (satu `assign` atau satu blok `always`) yang memuat baris bug, bukan kelompok lengan `case`.
4. **Tanpa tangga eskalasi.** Satu ronde per kondisi, supaya yang diukur hanya informasi lokasi.
5. **Format edit (F4) dibangun sebelum F1**, karena model DGX tidak bisa menulis ulang modul panjang.
6. **Metrik utama F1 = lolos (PASS testbench)**, belum "benar". Hakim akhir (stimulus baru + Yosys) baru dibangun di F2. Semua kandidat disimpan, jadi bisa dinilai ulang nanti.

## Sampel

- 20 pasangan dev: `eval/f1_pairs.txt`, dipilih oleh `scripts/select_f1_pairs.py`. Seed 42, berstrata per operator, maks 1 per soal.
  - Yang dibuang: soal GATE 2, soal perbandingan model, Prob012, dan dua soal "debug" (Prob062, Prob123).
- Cadangan 28 pasangan: `eval/f1_reserve.txt`.
- Tier X400 dibangun untuk ke-48 pasangan (`python tools/build_tier_x.py --lines 400 --pairs-file eval/f1_x400_build.txt`).
  - **47/48 lolos keempat pemeriksaan §5.2**, termasuk 20/20 pasangan utama, jadi tidak ada penggantian.
  - Yang dibuang: `Prob106_always_nolatches__case_value__L13`, karena stimulus acak tidak memicu bug-nya.
  - Panjang: 346–388 baris kode tidak kosong (header port ikut dihitung), 25–60 sambungan, spec ±32 KB.
- Filler hanya dari split dev (Prob001–127).

## Mesin

- `qwen3.8:latest`, digest `aaee06c39dcf`. Runner berhenti kalau digest-nya beda.
- Ollama bersama DGX lewat tunnel, `FIXER_REASONING_EFFORT=none`, seed 42, temperatur 0.
- Backend `http` tanpa tool. Hasil di `results/v3/f1/`.

## Aturan hitung (`src/repair_v3.py`)

- **Anggaran:** 5 jawaban model per pasangan × kondisi. Jawaban dari cache ikut dihitung.
- **Gangguan layanan** tidak memakai anggaran. Kalau terjadi 3× berturut-turut, statusnya `LIMIT api_unavailable` dan boleh di-resume.
- **Timeout 300 s** tidak memakai anggaran. Kalau terjadi 3×, statusnya `LIMIT timeout` dan dilaporkan terpisah dari `FAIL`.
- **Jawaban yang tidak bisa dipakai** (format salah, edit di luar baris yang boleh, lebih dari 5 baris) memakai anggaran dan masuk riwayat.
- Kandidat yang lebih baik diterima. Yang tidak lebih baik di-rollback dan diringkas ke model.
- Tidak ada batas waktu per pasangan.
- Urutan run: per pasangan, S lalu X400, dan semua kondisi berurutan, supaya beban DGX terbagi rata.

## Metrik

1. **Utama:** PASS per kondisi × tier, dengan selang Wilson 95%.
2. PASS di jawaban pertama; PASS yang menyentuh baris bug (K1, K4).
3. Jawaban ditolak format/guard, `LIMIT`, token masuk/keluar, detik.
4. Uji McNemar berpasangan untuk K4 vs K1 per tier (eksploratif, N=20).

## Gerbang H (dari blueprint, tidak diubah)

| Hasil | Tindakan |
|---|---|
| X400: K4 − K1 ≥ 15 poin | Lanjut rencana penuh |
| X400: K4 ≈ K1, keduanya tinggi | Coba X800 dan/atau model lebih lemah (20 pasangan). Kalau tetap sama: belok, RQ3–RQ4 jadi inti, RQ1 dilaporkan sebagai hasil negatif |
| X400: K4 ≈ K1, keduanya rendah | Perbaiki B dulu, ulangi F1 |
| S: K0 ≥ K1 | Tier S turun jadi uji kewarasan; tulis sebagai temuan |

## Konteks yang sudah diketahui sebelum run

`python scripts/x_tier_cone_stats.py`: kalau kita menelusur nama sinyal mundur dari output yang gagal (informasi yang juga diterima K1 lewat umpan balik simulator):
- Di **18/20** pasangan X400, potongan bug langsung menulis salah satu output yang gagal.
- Kerucutnya median **3 potongan dari 68** (±5% baris).

Artinya, umpan balik simulator sudah memberi petunjuk lokasi yang kuat di Tier X ini. Hasil K4 ≈ K1 bisa berarti model memakai petunjuk itu sendiri, dan itu harus ditulis saat membaca Gerbang H. Kedalaman bug ini (bug langsung di depan output) lebih dangkal dari desain nyata.

## Cara cek

```
python -m pytest tests -q
python tools/build_tier_x.py --lines 400 --pairs-file eval/f1_x400_build.txt   # = f1_pairs + f1_reserve
python scripts/x_tier_cone_stats.py
python scripts/run_f1.py --pairs-file eval/f1_pairs.txt --out results/v3/f1   # butuh tunnel + env (lihat docstring)
```

## Koreksi dari uji coba, sebelum run resmi (25 November, malam)

Uji coba di 1 pasangan cadangan (`Prob082_lfsr32__posedge_to_negedge__L17`, bukan bagian dari 20 pasangan F1, di `results/f1_smoke/`, bukan `results/v3/`) menemukan dua bug di perkakas, bukan di model:

1. **Guard v2 menghitung panjang blok, bukan baris yang berubah.** Model menyalin seluruh potongan 17–22 ke OLD/NEW tapi hanya mengubah `negedge` → `posedge`. Guard menghitung 6 baris dan menolak perbaikan yang benar 5 kali berturut-turut. Sekarang yang dihitung adalah baris yang benar-benar berbeda di dalam blok (`Hunk.size`). Batasnya tetap 5.
2. **`END` yang hilang di baris terakhir** membuat jawaban dianggap tidak berisi blok. Sekarang blok boleh berakhir di ujung jawaban atau sebelum `EDIT` berikutnya.

Setelah koreksi, uji coba diulang dari awal: K1 dan K4 di S dan X400 PASS di jawaban pertama; K0 gagal 5 kali karena modulnya sendiri gagal compile (`q` dideklarasikan wire). Jawaban K0 identik dengan uji coba pertama (seed 42). Aturan lain tidak berubah.
