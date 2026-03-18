# Roadmap Proyek VeriFix: Autonomous Multi-Agent System for Verilog Bug Localization and Functional Repair

## 1. Pendahuluan

Dokumen ini menyajikan roadmap komprehensif untuk proyek VeriFix, sebuah sistem multi-agen otonom yang dirancang untuk lokalisasi bug dan perbaikan fungsional pada kode Verilog menggunakan Large Language Models (LLMs) domain-spesifik. Proyek ini akan memanfaatkan infrastruktur NVIDIA DGX Spark untuk fine-tuning model dan akan dikembangkan dengan akses jarak jauh menggunakan laptop.

## 2. Ringkasan Proyek VeriFix

Proyek VeriFix bertujuan untuk mengatasi tantangan verifikasi chip yang memakan waktu di industri semikonduktor. Solusi yang diusulkan adalah _Autonomous Debugging Pipeline_ yang terdiri dari tiga agen AI yang terintegrasi:

*   **Agent A (The Localizer):** Menggunakan _contrastive embeddings_ untuk memetakan spesifikasi desain ke kode RTL dan menentukan lokasi bug dengan akurasi target >90%.
*   **Agent B (The Fixer - Verilog-Llama):** Model LLM (7B - 13B parameter) yang di-_fine-tune_ khusus menggunakan teknik LoRA/QLoRA di atas dataset Verilog sintetis dan nyata.
*   **Agent C (The Validator):** Menghubungkan hasil perbaikan ke simulator Icarus Verilog untuk pengecekan fungsionalitas secara otomatis.

Target akhir proyek ini adalah model Verilog-Llama yang dioptimasi untuk efisiensi PPA, mampu memperbaiki bug fungsional pada RISC-V Core dengan _pass@1 rate_ di atas 85% pada benchmark VerilogEval-v2, dan menghasilkan tool berbasis CLI/GUI yang siap di-deploy dalam lingkungan Docker.

## 3. Roadmap Proyek

Roadmap ini dibagi menjadi beberapa fase utama, dengan perkiraan durasi dan tugas-tugas kunci:

### Fase 1: Persiapan Lingkungan & Data (Bulan 1-2)

| Tugas Kunci                                      | Deskripsi                                                                                                                                                     | Durasi Estimasi | Keterangan                                                  |
| :----------------------------------------------- | :------------------------------------------------------------------------------------------------------------------------------------------------------------ | :-------------- | :---------------------------------------------------------- |
| **Akses DGX Spark**                              | Konfigurasi akses jarak jauh dari laptop ke NVIDIA DGX Spark. Pastikan konektivitas dan lingkungan pengembangan (misalnya, Docker, driver NVIDIA, CUDA) siap. | 2 Minggu        | Prioritas utama untuk fine-tuning.                          |
| **Riset & Pemilihan LLM Dasar**                  | Identifikasi LLM dasar (misalnya, Llama 7B/13B) yang paling sesuai untuk fine-tuning.                                                                         | 1 Minggu        | Pertimbangkan lisensi dan performa awal.                    |
| **Pengembangan & Generasi Dataset Bug (BugGen)** | Implementasi atau adaptasi tool seperti BugGen untuk menghasilkan dataset bug Verilog sintetis. Fokus pada diversitas dan realisme bug.                       | 4 Minggu        | **Kritis:** DGX Spark tidak berguna tanpa data berkualitas. |
| **Pengumpulan Dataset Verilog Nyata**            | Cari dan kurasi dataset Verilog nyata yang berkualitas tinggi (misalnya, dari proyek open-source, repositori publik).                                         | 3 Minggu        | Pelengkap dataset sintetis.                                 |
| **Setup Icarus Verilog**                         | Instalasi dan konfigurasi simulator Icarus Verilog di lingkungan pengembangan (lokal dan/atau DGX Spark) untuk validasi fungsional.                           | 1 Minggu        | Pastikan integrasi awal dapat dilakukan.                    |

### Fase 2: Pengembangan Agen (Bulan 3-6)

| Tugas Kunci | Deskripsi | Durasi Estimasi | Keterangan |
| :---------- | :-------- | :-------------- | :--------- |
| **Pengembangan Agent A (The Localizer)** | Implementasi _contrastive embeddings_ dan algoritma untuk lokalisasi bug. Latih model awal menggunakan dataset yang telah disiapkan. | 6 Minggu | Target akurasi >90%. |
| **Fine-tuning Agent B (Verilog-Llama)** | Lakukan fine-tuning LLM dasar (LoRA/QLoRA) pada DGX Spark menggunakan dataset bug Verilog. Iterasi dan optimasi parameter fine-tuning. | 8 Minggu | Manfaatkan penuh kemampuan DGX Spark. |
| **Pengembangan Agent C (The Validator)** | Integrasikan Agent C dengan Icarus Verilog. Buat skrip dan antarmuka untuk menjalankan simulasi otomatis dan mengevaluasi fungsionalitas perbaikan. | 4 Minggu | Pastikan _pipeline_ validasi berjalan mulus. |
| **Integrasi Awal Agen** | Bangun _pipeline_ dasar yang menghubungkan Agent A, B, dan C untuk alur kerja _cascade inference_ awal. | 2 Minggu | Verifikasi komunikasi antar agen. |

### Fase 3: Evaluasi & Optimasi (Bulan 7-9)

| Tugas Kunci | Deskripsi | Durasi Estimasi | Keterangan |
| :---------- | :-------- | :-------------- | :--------- |
| **Evaluasi Komprehensif (VerilogEval-v2)** | Uji sistem terintegrasi pada benchmark VerilogEval-v2. Analisis _pass@1 rate_ dan identifikasi area perbaikan. | 4 Minggu | Target _pass@1 rate_ >85% pada RISC-V Core. |
| **Optimasi Model & Agen** | Berdasarkan hasil evaluasi, lakukan iterasi fine-tuning, perbaikan algoritma lokalisasi, dan optimasi integrasi validator. | 6 Minggu | Fokus pada peningkatan performa dan efisiensi PPA. |
| **Pengembangan Antarmuka (CLI/GUI)** | Bangun antarmuka pengguna (CLI/GUI) untuk tool VeriFix. Pastikan kemudahan penggunaan dan integrasi dengan alur kerja EDA. | 4 Minggu | Siapkan untuk deployment Docker. |
| **Dokumentasi Teknis** | Buat dokumentasi lengkap mengenai arsitektur sistem, implementasi agen, proses fine-tuning, dan panduan penggunaan tool. | 2 Minggu | Penting untuk keberlanjutan proyek. |

### Fase 4: Deployment & Finalisasi (Bulan 10)

| Tugas Kunci | Deskripsi | Durasi Estimasi | Keterangan |
| :---------- | :-------- | :-------------- | :--------- |
| **Containerisasi (Docker)** | Paket seluruh sistem VeriFix ke dalam kontainer Docker untuk deployment yang mudah dan konsisten. | 2 Minggu | Memastikan portabilitas. |
| **Pengujian Akhir & Validasi** | Lakukan pengujian end-to-end dan validasi fungsionalitas akhir. | 2 Minggu | Pastikan semua target tercapai. |
| **Presentasi & Laporan Akhir** | Siapkan presentasi proyek dan laporan akhir yang merangkum hasil, pembelajaran, dan potensi pengembangan lebih lanjut. | 1 Minggu | Komunikasi hasil proyek.

## 4. Brutal Reality Check (Nasihat Advisor)

Berdasarkan masukan dari advisor, beberapa poin krusial yang perlu diperhatikan:

*   **Data adalah Kunci:** Kualitas dan kuantitas dataset training sangat menentukan keberhasilan proyek. Prioritaskan pengembangan atau pengumpulan dataset bug yang realistis dan beragam menggunakan tool seperti BugGen.
*   **Simulation Overhead:** Integrasi dengan simulator Icarus Verilog bisa menjadi kompleks. Alokasikan waktu yang cukup untuk memastikan lingkungan simulasi stabil dan terintegrasi dengan baik, jangan sampai menghabiskan terlalu banyak waktu pada _environment_ daripada pengembangan AI.
*   **Opportunity Cost:** Model yang dihasilkan harus secara signifikan lebih unggul dari LLM umum (seperti GPT-4) dalam konteks Verilog, terutama pada _edge cases_ hardware. Fokus pada keunggulan domain-spesifik untuk membuktikan nilai jual proyek.

## 5. Referensi Paper dan Pengalaman Serupa

Berikut adalah beberapa paper dan sumber informasi yang relevan dengan proyek VeriFix, yang membahas lokalisasi bug, perbaikan kode, dan penggunaan LLM dalam konteks Verilog:

*   **Location is Key: Leveraging Large Language Model for Functional Bug Localization in Verilog** [1]
    *   Paper ini memperkenalkan LiK, solusi LLM _open-source_ untuk melokalisasi error fungsional pada _snippet_ Verilog. LiK mencapai akurasi lokalisasi tinggi (93.3% _pass@1_ pada dataset berbasis RTLLM), melampaui GPT-4 (77.9%) dan sebanding dengan Claude-3.5 (90.8%). Lokasi bug yang diperoleh LiK secara signifikan meningkatkan efisiensi perbaikan bug GPT-3.5 (dari 40.39% menjadi 58.92% _Functional pass@1_). Yang menarik, LiK hanya membutuhkan spesifikasi desain dan _snippet_ kode yang salah, tanpa memerlukan _testbench_, _assertion_, atau tool EDA lainnya.

*   **BugGen: A Self-Correcting Multi-Agent LLM Pipeline for Realistic RTL Bug Synthesis** [2]
    *   BugGen adalah _pipeline_ multi-agen otonom pertama yang memanfaatkan LLM untuk secara sistematis menghasilkan, menyisipkan, dan memvalidasi bug fungsional realistis di RTL. BugGen mempartisi modul, memilih target mutasi melalui arsitektur agen _closed-loop_, dan menggunakan mekanisme penyempurnaan dan _rollback_ iteratif untuk memastikan kebenaran sintaksis dan deteksi fungsional. Evaluasi pada lima blok IP OpenTitan menunjukkan BugGen menghasilkan 500 bug unik dengan akurasi fungsional 94% dan mencapai _throughput_ 17.7 bug tervalidasi per jam, lebih dari lima kali lebih cepat dari penyisipan manual oleh ahli. Dataset yang dihasilkan BugGen juga digunakan untuk melatih model _failure triage_ berbasis ML, mencapai akurasi klasifikasi tinggi (88.1%-93.2%).

*   **Revisiting VerilogEval: A Year of Improvements in Large-Scale Verilog Code Generation Benchmarking** [3]
    *   VerilogEval-v2 adalah benchmark yang ditingkatkan untuk mengevaluasi performa LLM dalam konteks generasi kode Verilog untuk desain hardware. Versi ini mendukung tugas _code completion_ dan _specification-to-RTL_ untuk lebih sesuai dengan _instruction-tuning_.

*   **Fine-Tuning Language Models on NVIDIA DGX Spark** [4]
    *   Artikel ini membahas strategi fine-tuning (Full fine-tuning, LoRA, QLoRA) untuk model bahasa pada NVIDIA DGX Spark. Ini memberikan panduan tentang bagaimana LoRA dan QLoRA mengoptimalkan proses fine-tuning, membuat model AI canggih lebih mudah diakses dan _scalable_.

## 6. Kesimpulan

Roadmap ini menyediakan kerangka kerja terstruktur untuk pengembangan proyek VeriFix. Dengan fokus pada persiapan data yang cermat, pemanfaatan NVIDIA DGX Spark secara efektif, dan integrasi yang mulus dengan simulator, proyek ini memiliki potensi besar untuk memberikan kontribusi signifikan pada efisiensi verifikasi desain hardware. Referensi yang diberikan akan menjadi panduan berharga selama proses pengembangan.

## 7. Referensi

[1] Bingkun Yao, Ning Wang, Jie Zhou, Xi Wang, Hong Gao, Zhe Jiang, Nan Guan. (2024). _Location is Key: Leveraging Large Language Model for Functional Bug Localization in Verilog_. arXiv preprint arXiv:2409.15186. [https://arxiv.org/abs/2409.15186](https://arxiv.org/abs/2409.15186)
[2] Surya Jasper, Minh Luu, Evan Pan, Aakash Tyagi, Michael Quinn, Jiang Hu, David Kebo Houngninou. (2025). _BugGen: A Self-Correcting Multi-Agent LLM Pipeline for Realistic RTL Bug Synthesis_. arXiv preprint arXiv:2506.10501. [https://arxiv.org/abs/2506.10501](https://arxiv.org/abs/2506.10501)
[3] Revisiting VerilogEval: A Year of Improvements in Large-Scale Verilog Code Generation Benchmarking. [https://arxiv.org/html/2408.11053v2](https://arxiv.org/html/2408.11053v2)
[4] Fine-Tuning Language Models on NVIDIA DGX Spark. [https://medium.com/my-aiml/fine-tuning-language-models-on-nvidia-dgx-spark-76cbf9f67809](https://medium.com/my-aiml/fine-tuning-language-models-on-nvidia-dgx-spark-76cbf9f67809)