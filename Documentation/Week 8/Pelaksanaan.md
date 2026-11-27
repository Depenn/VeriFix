> **ARSIP v1 (label 27 Nov 2026).** Dokumen fase v1 (Okt–Nov 2026), disimpan sebagai riwayat, bukan acuan. Scope, angka, dan status yang berlaku ada di `VERIFIX-FACTS.md`; rencana aktif di `VeriFix-Project-Details(new).md` (Blueprint v3).
>
> Isinya pemilihan mesin AI untuk Agent B pipeline v1, bukan hasil fase 8. Ringkasan di FACTS §6d; model v3 diputuskan 25 Nov (FACTS §7, F0).

# Pemilihan mesin AI untuk Agent B

Catatan percobaan 9–10 November 2026. Semua angka berasal dari split dev dan dipakai untuk memilih mesin, **bukan akurasi VeriFix**.

## Kesimpulan

- **DGX Spark belum bisa dipakai** (9 Nov). CUDA gagal, jadi model jalan di CPU sekitar 0,5 token/detik. **Per 25 Nov GPU sudah dipakai lagi**, lihat bagian "DGX, 25 November" di bawah.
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

## Opsi model di Modal (cek dokumentasi, 10 November)

Belum ada yang di-deploy dan belum ada biaya. Semua isi bagian ini berasal dari halaman resmi Modal dan CLI `modal` 1.6.3, kecuali uji `.env.modal` yang dijalankan lokal.

| | Shared Endpoint | Dedicated Endpoint | Server buatan sendiri |
|---|---|---|---|
| Penagihan | Per token, sejak request pertama, tidak ditanggung kredit | Komputasi per detik, nol saat tidak ada container | Komputasi per detik |
| Model | 11 model, antara lain GLM 5.3 Flash NVFP4, DeepSeek V4.1 Flash 1017, Qwen3.8-Max | Daftar panjang, termasuk `Qwen/Qwen3.8-27B` | Bebas |
| GPU | Diatur Modal | Dipilih preset Modal, tidak dipublikasikan | Dipilih sendiri |
| Kode yang perlu ditulis | Tidak ada | Tidak ada | Server dan image |
| Perkiraan 336 panggilan | GLM Flash NVFP4 $0,71, DeepSeek 1017 $1,34, Qwen3.8-Max $8,74 | Tergantung GPU, belum diketahui | L4 sekitar $1,09/jam, L40S $2,24/jam |

Perkiraan token memakai asumsi yang sama seperti di atas: input 4.000 dan output 3.000 token per panggilan.

**Pilihan untuk uji pertama: Dedicated Endpoint `Qwen/Qwen3.8-27B`.** Alasannya: tidak perlu menulis server, bobot modelnya tetap, tagihannya masuk komputasi, dan sumber `serve.py` yang dihasilkan bisa dilihat kalau GPU-nya perlu diganti. Nemotron 3 Ultra 550B tidak realistis di kredit $30, karena bobot NVFP4-nya diperkirakan sekitar 275 GB, jadi hasil 10/10 di OpenRouter tidak bisa dibawa ke sini.

Temuan lain:

- Batas 150 detik dan redirect 303 di dokumentasi Modal hanya disebut untuk Web Functions, termasuk `modal.web_server`. Endpoint memakai Server, dan dokumentasi Server menyebut timeout diatur klien atau server. Ini belum diuji.
- Server menjawab 503 kalau belum ada container yang siap. Di pipeline, tiga gangguan berturut-turut menjadi `LIMIT` dengan alasan `api_unavailable`, jadi server harus dipanaskan dulu sebelum batch.
- Token proxy dikirim sebagai `Authorization: Bearer wk-<id>.ws-<secret>`, jadi cocok dengan `FIXER_API_KEY` tanpa mengubah kode.

Uji lokal `.env.modal` dengan token palsu, tanpa panggilan jaringan: kalau `FIXER_API_KEY` ada di file itu, Fixer memakainya. Kalau barisnya tidak ada, Fixer mengambil kunci OpenRouter dari `.env` dan akan mengirimnya ke URL Modal. Karena itu baris tersebut wajib ada.

Belum diketahui: apakah kredit $30 pasti menanggung Dedicated Endpoint (FAQ harga hanya menyebut Functions dan Sandboxes), dukungan `seed`, dan kecepatannya di soal sungguhan.

### Endpoint dibuat (10 November)

Endpoint `verifix-qwen38` dibuat dari `Qwen/Qwen3.8-27B` revisi `1d4bf0f2ff6012fd82039f2fa52739d0dd7c60c0`. Nilai `model` yang harus dikirim adalah `verifix-qwen38`.

- GPU preset: **H200**, memakai SGLang. GPU-nya $4,54/jam, jadi sekitar $4,6–4,9/jam bersama CPU dan RAM (jatah CPU/RAM preset belum diketahui).
- Startup container pertama: 193 detik.
- Tes bawaan server: satu request 64 token, sekitar 200 token/detik. Sampelnya terlalu kecil untuk dijadikan angka kecepatan.
- Container turun sendiri ke nol kurang dari 7 menit setelah siap, tanpa ada request. Jeda bawaannya belum diukur tepat.
- `modal endpoint stop` bersifat permanen, jadi tidak dipakai untuk jeda.

Belum ada request dari pipeline, jadi belum ada hasil.

## DGX, 25 November

Output dikirim user. Saat dicek, GPU sedang dipakai proses lain (utilisasi 95%), jadi angka di bawah adalah angka saat rebutan.

| Cek | Hasil |
|---|---|
| `nvidia-smi` | Tidak ada `ERR!`, 68°C, ada proses yang memakai memori GPU |
| `/api/ps` sebelum uji | Kosong, tidak ada model termuat di Ollama bersama |
| `qwen3.8:latest` (digest `aaee06c39dcf`, 27,3B Q4_K_M) | `size_vram` = `size` = 18,6 GB, jadi masuk penuh ke GPU. Muat 16,1 s, **5,6 token/detik** (46 token) |
| `qwen3.6:35b-a3b` (digest `a7eb95c53bcf`) | Muat 101,9 s, 1,6 token/detik (44 token). `size_vram` tidak dicek, model 27B masih termuat |

Prompt: "Write a Verilog module for a 2-input XNOR gate.", `think: false`, maks 200 token.

Perkiraan kasar dari 5,6 token/detik: jawaban modul VerilogEval utuh (±300–600 token) butuh ±1–2 menit per panggilan, masih di bawah batas 300 s. Dengan thinking menyala, ribuan token tidak muat di batas itu, jadi jalur `http` sekarang bisa mengirim `reasoning_effort` lewat `FIXER_REASONING_EFFORT`. Kecepatan baca prompt belum diukur, dan ini penting untuk Tier X yang modulnya ratusan baris.

### Uji lewat tunnel (25 November)

Tunnel `ssh -N -L 11435:localhost:11434` dibuka user. Pipeline dan pengukuran dijalankan dari laptop.

| Uji | Hasil |
|---|---|
| Pipeline v1, `Prob012_xnorgate__logic_invert__L8` (dev), `qwen3.8:latest`, `FIXER_REASONING_EFFORT=none`, seed 42 | **PASS**, 1 panggilan, 32,3 s termasuk memuat model. 455 token masuk, 40 keluar, `finish_reason=stop`, tanpa blok thinking. Hasil di `results/dgx_smoke/` |
| Baca prompt 2.596 token | 16,1 s (162 token/detik), keluaran 3,4 token/detik |
| Baca prompt 10.426 token | 50,3 s (207 token/detik), keluaran 2,5 token/detik |

Perkiraan untuk Tier X400 (prompt ±6.000 token, edit ±100–300 token): ±30 s baca + ±40–120 s tulis, jadi ±1–2,5 menit per panggilan. Menulis ulang modul 400 baris (±4.000 token keluar) butuh ±25 menit, jauh di atas batas 300 s. Jadi di DGX format edit v3 wajib dan K0 `regen` di tier X tidak layak. Semua angka diambil saat GPU dipakai bersama.

### Qwen3.8 di 10 pasangan dev yang sama (25 November)

Aturan sama dengan perbandingan 10 Nov (pasangan, prompt, guard, batas, Agent A, temperatur 0, seed 42). Bedanya: thinking dimatikan (`FIXER_REASONING_EFFORT=none`), karena dengan thinking satu panggilan tidak muat di 300 s. Hasil di `results/dgx/compare_qwen38/`, log di `results/dgx_compare_qwen38.log`.

| Metrik | Qwen3.8 27B (DGX) | Nemotron 3 Ultra (10 Nov) | North Mini Code (10 Nov) |
|---|---|---|---|
| PASS ronde 1 yang menyentuh baris bug | 9/10 | 9/10 | 7/10 |
| PASS total | 9/10 | 10/10 | 8/10 |
| `FAIL` / `LIMIT` | 1 / 0 | 0 / 0 | 1 / 1 |
| Panggilan API | 24 | 16 | 30 |
| Waktu total | 19 menit | 28 menit | 50 menit |
| Gangguan layanan | 0 | 1 timeout | 0 |

Semua 19 jawaban yang terekam `finish_reason=stop`, tanpa blok thinking, `served_model=qwen3.8:latest`. Token masuk median 1.833 (maks 3.574).

Satu-satunya kegagalan, `Prob113` (label `4'h3` ganda di K-map), berakhir `FAIL max_iters`: 15 panggilan, 10 iterasi, eskalasi ke ronde 2. Di iterasi 1–4 model mengubah baris yang sama (10, 11, 17, 18) dan mendapat 18 mismatch yang sama, jadi riwayat percobaan yang ditolak tidak cukup membuatnya mencoba jawaban lain. Nemotron juga butuh 4 panggilan di soal ini.

Menurut aturan yang ditulis sebelum run, selisih 1–2 pasangan dari 10 belum berarti. Jadi Qwen3.8 di DGX **setara** dengan Nemotron di sampel ini, bukan lebih buruk atau lebih baik.
