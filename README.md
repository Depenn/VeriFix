# Definition
Pilihan yang rasional. Lu nggak mau cuma bikin tugas kuliah "ecek-ecek" selagi punya akses ke **NVIDIA DGX Spark**. Strategi Perplexity ini emang dirancang buat skala industri.

Berikut adalah deskripsi teknis formal yang bisa lu kasih ke dosen atau tim lu. Deskripsi ini "padat" dan langsung ke intinya (tanpa omong kosong):

---

# Project Proposal: VeriFix

**Judul:** _Autonomous Multi-Agent System for Verilog Bug Localization and Functional Repair using Domain-Specific LLMs._

## 1. Latar Belakang & Masalah (The "Why")

Di industri semikonduktor modern (seperti TSMC atau MediaTek), proses verifikasi memakan waktu hingga **70%** dari siklus desain chip. Model bahasa umum (GPT-4/Claude) gagal dalam tugas ini karena:

1. **Halusinasi Logika:** Tidak memahami dependensi hardware yang kompleks (misal: _clock cycles_, _non-blocking assignments_).
    
2. **Data Scarcity:** Minimnya dataset Verilog yang berkualitas tinggi di publik.
    
3. **Disconnected Pipeline:** AI umum hanya bisa "menebak" teks tanpa tahu apakah kodenya benar secara fungsional di simulator.
    

## 2. Solusi & Inovasi (The "How")

Project ini membangun sebuah **Autonomous Debugging Pipeline** yang memanfaatkan infrastruktur **NVIDIA DGX Spark** untuk melakukan _Heavy-Lift Fine-Tuning_.

## **Arsitektur Sistem (Multi-Agent Pipeline)**

Sistem ini bekerja bukan sebagai chatbot, melainkan rangkaian agen AI yang saling terintegrasi:

- **Agent A (The Localizer):** Menggunakan _contrastive embeddings_ untuk memetakan spesifikasi desain ke kode RTL dan menentukan lokasi bug (_Bug Localization_) dengan akurasi target >90%.
    
- **Agent B (The Fixer - Verilog-Llama):** Model LLM (7B - 13B parameter) yang telah di-_fine-tune_ khusus menggunakan teknik **LoRA/QLoRA** di atas dataset Verilog sintetis dan nyata.
    
- **Agent C (The Validator):** Secara otomatis menghubungkan hasil perbaikan ke simulator **Icarus Verilog** untuk pengecekan fungsionalitas.
    

## 3. Workflow Teknis (Cascade Inference)

Proses pengerjaan input dilakukan secara bertahap untuk meminimalisir error:

1. **Embedding:** Mengonversi kode RTL dan spesifikasi ke ruang vektor untuk memahami konteks arsitektur.
    
2. **Ranking:** Mengidentifikasi dan memprioritaskan baris kode yang paling berpotensi menyebabkan kegagalan simulasi.
    
3. **Generation:** Melakukan perbaikan kode secara presisi pada titik bug yang telah diidentifikasi.
    

## 4. Target Akhir & Benchmark (The MVP)

- **Model:** Fine-tuned Verilog-Llama yang dioptimasi untuk efisiensi PPA (_Power, Performance, Area_).
    
- **Benchmark:** Mampu memperbaiki bug fungsional pada **RISC-V Core** dengan _pass@1 rate_ di atas 85% pada benchmark VerilogEval-v2.
    
- **Delivery:** Tool berbasis CLI/GUI yang siap di-deploy dalam lingkungan Docker untuk integrasi ke alur kerja EDA profesional.