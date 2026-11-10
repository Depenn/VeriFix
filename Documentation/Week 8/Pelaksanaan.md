# Pemilihan mesin AI untuk Agent B

Catatan percobaan 9–10 November 2026. Semua angka berasal dari split dev dan dipakai untuk memilih mesin, **bukan akurasi VeriFix**.

## Kesimpulan

- **DGX Spark belum bisa dipakai.** CUDA gagal, jadi model jalan di CPU sekitar 0,5 token/detik.
- **Belum ada biaya yang dikeluarkan.** OpenRouter dan Modal dihitung, tapi diputuskan mencoba model gratis dulu.
- **Jalur `http` lewat OpenRouter terbukti jalan dengan model sungguhan,** termasuk penanganan error 429 sebagai gangguan layanan, bukan `FAIL`.
- **Nemotron 3 Ultra gratis jadi kandidat utama untuk diuji lanjut.** Hasilnya 10/10 PASS, North Mini Code 8/10. Selisih ini belum cukup untuk menyebut Nemotron lebih baik, karena sampelnya hanya 10 pasangan.

## DGX Spark jurusan

Ollama bersama di DGX berisi `qwen3.8:latest` dan bobotnya tidak memakai kuota disk pribadi, tapi `size_vram` bernilai 0. Soal XNOR kecil tidak selesai dalam 300 detik dengan thinking, dan selesai dalam 73 detik tanpa thinking. Container baru dengan `--gpus=all` juga gagal dengan `No CUDA GPUs are available`, jadi masalahnya ada di level mesin. Rincian untuk admin ada di [`Diagnosa-DGX.md`](Diagnosa-DGX.md).

## Opsi berbayar

Dihitung dari harga resmi 10 November, untuk 336 panggilan dengan input 4.000 dan output 3.000 token per panggilan. Kecepatan Modal belum pernah diukur dan diasumsikan 30 token/detik.

| | OpenRouter lewat DeepInfra | Modal L4 (24 GB) |
|---|---|---|
| Harga | $0,15 input, $1,875 output per 1 juta token, ditambah 5,5% saat beli kredit | Sekitar $1,09/jam, termasuk CPU dan RAM |
| Perkiraan total | $2,21 | $11,14, belum termasuk cold start dan debugging |
| Persiapan | Isi `.env` | Membuat server model sendiri |
| Pengendalian model | Provider dan presisi bisa dikunci, versi tidak | File model dan program sepenuhnya dikendalikan |

Keputusan: belum membayar, karena belum ada jalur yang teruji dengan model sungguhan.

## Model gratis OpenRouter

Daftar diambil langsung dari API OpenRouter pada 10 November. Qwen3.8 27B tidak punya versi gratis. Dari 16 entri gratis, tiga dipilih karena menerima teks, mendukung `seed`, dan tidak punya tanggal kedaluwarsa.

| Model | Provider | Prob012 |
|---|---|---|
| `google/gemma-4-26b-a4b-it:free` | Google AI Studio | Gagal 2 kali: 429 dari kolam bersama provider. Tidak ikut perbandingan |
| `cohere/north-mini-code:free` | Cohere | PASS, 1 panggilan |
| `nvidia/nemotron-3-ultra-550b-a55b:free` | Nvidia | PASS, 1 panggilan |

Batas akun gratis: 20 request per menit dan 50 per hari. Pengujian ini memakai 46 dari jatah 50 pada 10 November.

## Perbandingan 10 pasangan dev

### Aturan (ditulis sebelum run)

**Sampel.** 10 pasangan dev di [`eval/model_compare_pairs.txt`](../../eval/model_compare_pairs.txt), dipilih oleh [`scripts/select_model_compare_pairs.py`](../../scripts/select_model_compare_pairs.py): seed 42, berstrata per operator, maksimal 1 pasangan per soal. Soal GATE 2 dan Prob012 dibuang, supaya memilih model tidak mencemari GATE 2 ulang.

**Yang dibekukan.** Prompt, guard, batas, dan Agent A tidak berubah. Semua model memakai jalur `http` tanpa tool, temperatur 0, seed 42, satu provider tanpa cadangan otomatis, dan thinking bawaan model.

**Urutan penilaian.**

1. Jumlah PASS di ronde 1 yang menyentuh baris bug.
2. Jumlah PASS total.
3. Jumlah panggilan API yang lebih sedikit.

**Cara membaca hasil.** Selisih 1–2 pasangan dari 10 dianggap belum berarti, karena sampelnya kecil. Gangguan layanan seperti 429 bukan kegagalan model, dan pasangannya dilanjutkan dengan `--resume`. Hasil `FAIL` tidak diulang.

### Hasil

| Metrik | Nemotron 3 Ultra | North Mini Code |
|---|---|---|
| PASS ronde 1 yang menyentuh baris bug | 9/10 | 7/10 |
| PASS total | 10/10 | 8/10 |
| `FAIL` / `LIMIT` | 0 / 0 | 1 / 1 |
| Panggilan API | 16 | 30 |
| Waktu total | 28 menit | 50 menit |
| Median waktu per langkah Agent B | 65 detik | 116 detik |
| Langkah Agent B 200 detik atau lebih | 4 dari 12 | 8 dari 18 |
| Rata-rata token output per pasangan (jawaban diterima) | 3.259 | 16.715 |
| Gangguan layanan | 1 timeout 300 detik | 0 |

Kedua model dijalankan bersamaan di layanan gratis, jadi angka waktunya bukan pengukuran kecepatan yang bersih.

### Kasus yang diperiksa manual

| Pasangan | Hasil | Temuan |
|---|---|---|
| `Prob113` | Kedua model PASS, tapi mengubah baris 12, bukan baris bug 11 | Bug-nya label `4'h3` ganda di baris 11 dan 12, keduanya bernilai `f = 0`. Mengubah salah satunya menjadi `4'h2` menghasilkan fungsi yang sama, jadi PASS ini sah |
| `Prob086` | Kedua model PASS dan juga mengubah baris 9 | Selain perbaikan `reset`, `always @(q)` menjadi `always @(*)`. Blok itu hanya membaca `q`, jadi perilakunya sama |
| `Prob024` | North Mini Code `FAIL` | Semua dari 10 panggilan ditolak guard karena menambah logika terlalu banyak |
| `Prob110` | North Mini Code `LIMIT` | Melewati batas waktu pasangan (1.151 detik, 6 panggilan), layanan sedang lambat |

### Yang bisa dan belum bisa disimpulkan

Nemotron unggul di ketiga urutan penilaian. Tapi selisih PASS-nya 2 dari 10, dan menurut aturan yang ditulis sebelum run, itu belum berarti. Jadi Nemotron dipilih sebagai kandidat untuk diuji lanjut, bukan terbukti lebih baik.

Belum diketahui:

- Apakah model gratis ini tetap tersedia selama fase 8 dan 9. Kalau ditarik di tengah jalan, kedua fase harus diulang dengan model lain.
- Apakah `seed` membuat jawabannya berulang. Ini belum diuji.
- Bagaimana performa Qwen3.8 27B, karena tidak ada versi gratisnya.
