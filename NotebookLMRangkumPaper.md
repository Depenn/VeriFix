> **ARSIP (label 27 Nov 2026).** Ringkasan ini dibuat AI dan belum dicek ke PDF. Ringkasan *HDL-FixBench* (§4) menggambarkan paper yang tidak ditemukan; jangan dikutip. Yang boleh dikutip hanya tabel "Terverifikasi" di `Documentation/F7/Kutipan.md`.

> **Catatan (2 Nov 2026):** bagian *Relevansi* di bawah ditulis berdasarkan proposal awal
> (Verilog-Llama, LoRA, Docker, contrastive embedding). Itu **sudah di luar scope**.
> Ringkasan paper-nya tetap berguna sebagai tinjauan pustaka. Acuan scope: `VERIFIX-FACTS.md`.

# 1. AutoVeriFix+
- **Rangkuman:** _Paper_ ini mengusulkan framework 3-tahap untuk generasi RTL dengan tingkat kebenaran fungsional yang tinggi. Tahapannya meliputi: (1) Menggunakan LLM untuk membuat model referensi berbasis Python, (2) Membuat kandidat RTL awal dan memperbaiki error sintaksis, (3) Melakukan pengujian _Concolic_ (simulasi konkrit dan simbolik) dan _trace-aware feedback_ untuk menangkap eksekusi _cycle-by-cycle_ dan status register guna menemukan bug fungsional tersembunyi serta memangkas logika redundan.
- **Relevansi untuk VeriFix:**
    - **Agent C (The Validator):** Anda bisa mengintegrasikan mekanisme umpan balik _trace-aware_ (jejak eksekusi internal) dari simulator (seperti Icarus Verilog) ke agen Anda, alih-alih hanya mengandalkan pesan "pass/fail". Dengan memberikan snapshot register dan jalur eksekusi kepada **Agent B (The Fixer)**, model dapat memahami hubungan sebab-akibat (causal) dari bug tersebut, memecahkan masalah "Disconnected Pipeline".

# 2. Bug Gen

- **Rangkuman:** Memperkenalkan _pipeline_ LLM multi-agen untuk menyintesis bug RTL yang realistis secara otomatis. Sistem ini mempartisi modul, memilih target mutasi, dan menggunakan mekanisme evaluasi dan _rollback_ otomatis untuk menghasilkan ribuan bug yang valid secara sintaksis dan fungsional untuk melatih model ML.
- **Relevansi untuk VeriFix:**
    - **Mengatasi "Data Scarcity":** Anda dapat membangun _pipeline_ serupa menggunakan _Bug Gen_ untuk menghasilkan kumpulan dataset sintetik (berisi pasangan _buggy code_ dan _fixed code_). Dataset skala besar ini kemudian sangat vital untuk proses _Heavy-Lift Fine-Tuning_ (LoRA/QLoRA) dari **Agent B (Verilog-Llama)**.

# 3. CodeV

- **Rangkuman:** Menyajikan _pipeline fine-tuning_ LLM yang memanfaatkan peringkasan multi-level (_multi-level summarization_) untuk menghasilkan data HDL berkualitas tinggi dari GitHub. Model dilatih dengan metode _Chat-FIM-Tag_ (Fill-in-Middle) sehingga ahli dalam pembuatan kode maupun melengkapi kode di tengah (_infilling_).
- **Relevansi untuk VeriFix:**
    - **Strategi Fine-Tuning Agent B:** Anda dapat mengadopsi teknik peringkasan multi-level untuk membersihkan dataset RTL mentah sebelum melatih Verilog-Llama. Selain itu, menambahkan format pelatihan FIM (Fill-in-Middle) ke Verilog-Llama akan memungkinkannya memperbaiki bug fungsional secara presisi (mengganti baris yang salah tanpa merusak sisa kode).

# 4. HDL-FixBench

- **Rangkuman:** Menyediakan _benchmark_ tingkat repositori (skala proyek) pertama untuk perbaikan bug hardware, yang berisi 57 kasus dari proyek open-source standar industri (seperti OpenTitan, CVA6). Lingkungannya di-_containerize_ untuk memastikan reproduktibilitas penuh berbasis simulasi.
- **Relevansi untuk VeriFix:**
    - **Target Akhir & Benchmark:** Saat ini Anda menggunakan VerilogEval-v2. HDL-FixBench menawarkan evaluasi _repository-level_ dengan Docker, yang sangat sejalan dengan target rilis _"Tool berbasis CLI/GUI siap di-deploy dalam lingkungan Docker"_ pada proposal VeriFix Anda. Ini adalah _benchmark_ uji akhir (_stress test_) untuk membuktikan bahwa multi-agen Anda berfungsi di dunia nyata.

# 5. Location is Key (LiK)

- **Rangkuman:** Menggunakan LLM open-source (Deepseek-coder-V2) secara spesifik untuk memetakan lokasi bug fungsional di Verilog hanya dengan melihat spesifikasi dan _snippet_ kode. _Paper_ ini menggunakan algoritma SimPO (jenis _Reinforcement Learning_) untuk mengurangi kesalahan model dalam menembak lokasi bug.
- **Relevansi untuk VeriFix:**
    - **Agent A (The Localizer):** Ini memvalidasi asumsi desain Anda bahwa AI dapat melakukan lokalisasi bug dengan akurasi tinggi tanpa perlu simulator di awal. Anda bisa menerapkan algoritma SimPO dan pra-pelatihan dengan _reasoning thoughts_ (alur penalaran langkah demi langkah) ke dalam arsitektur Agen A untuk mengoptimalkan _ranking_ dan deteksi baris yang rusak.

# 6. MEIC

- **Rangkuman:** Framework otomatisasi _debug_ RTL yang sangat bergantung pada iterasi dan perbaikan. MEIC menggunakan "Debug Agent" dan "Scorer Agent". _Scorer Agent_ mengevaluasi kandidat kode; bila buruk, sistem memicu _rollback_ ke versi terbaik sebelumnya agar LLM tidak semakin merusak kode.
- **Relevansi untuk VeriFix:**
    - **Arsitektur Sistem:** Mengintegrasikan **Agent C (Validator)** sebagai _Scorer_ yang tidak hanya menjalankan kompilasi (Icarus Verilog), tetapi juga memberikan _score_ pada kandidat kode. Penggunaan mekanisme **Rollback** sangat direkomendasikan untuk disematkan dalam alur kerja iteratif VeriFix, agar jika perbaikan dari Agen B merusak fungsi lain, model dapat kembali ke titik awal yang aman.

# 7. Revisiting VerilogEval

- **Rangkuman:** Mengevaluasi berbagai LLM modern pada benchmark VerilogEval v2. Menemukan bahwa _in-context learning_ (ICL) dan _prompt engineering_ (merubah instruksi tugas menjadi spesifikasi-ke-RTL) memberikan dampak besar yang sangat bervariasi pada _pass rate_ model.
- **Relevansi untuk VeriFix:**
    - **Benchmark & Interaksi Agen:** Anda harus menambahkan _In-Context Learning_ (contoh beberapa pasang _prompt-response_ perbaikan Verilog) ke dalam _system prompt_ **Agent B** secara dinamis untuk meningkatkan efisiensi PPA dan menekan "Halusinasi Logika" tanpa mengubah bobot (weights) Llama Anda.

# 8. SymDiReC

- **Rangkuman:** _Framework_ Neuro-Simbolik (_Divide-Retrieve-Conquer_) yang memecah tugas kompleks menjadi sub-komponen, mengambil blok RTL terverifikasi menggunakan _retriever_ berbasis logika simbolik, lalu merakitnya dengan LLM.
- **Relevansi untuk VeriFix:**
    - **Modul Workflow (Embedding & Generation):** Untuk meningkatkan _Contrastive embeddings_ pada arsitektur VeriFix, alih-alih hanya mencocokkan teks, pendekatan _Symbolic Decomposition_ dapat digunakan. Anda dapat memecah spesifikasi desain kompleks secara simbolik sebelum dimasukkan ke LLM untuk memastikan bahwa **Agent B** memperbaiki setiap komponen tanpa melanggar _dependensi hardware_ yang presisi (mengatasi halusinasi logika).

# 9. VeriInteresting

- **Rangkuman:** Studi empiris besar mengenai efek teknik _prompting_ (seperti _Structured prompting_, _Chain-of-Thought_, _Refinement_) pada pembuatan kode Verilog. Menemukan bahwa teknik yang sukses di ranah _software_ (seperti meminta model menulis ulang spesifikasi) terkadang malah memperburuk performa di perangkat keras (_semantic drift_).
- **Relevansi untuk VeriFix:**
    - **Strategi Workflow Agen B:** Hindari penggunaan _Prompt Refinement_ (meminta LLM untuk memperbaiki ulang _prompt_ awal) saat melakukan iterasi pembuatan kode karena bisa menyebabkan "specification drift" pada Verilog. Sebaliknya, Anda sebaiknya memusatkan perhatian pada **Structured Prompting** digabungkan dengan **Chain-of-Thought (CoT)** ringan, yang terbukti membantu model yang lebih kecil (seperti skala 7B-13B Verilog-Llama Anda) agar perbaikannya lebih stabil.