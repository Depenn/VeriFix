# DGX Spark sebagai mesin komputasi (hasil setup)

Dikerjakan 27 November 2026 setelah F6 selesai, atas permintaan user, karena laptop thin-and-light.

## Mesin

- `peta1`, Ubuntu 24.04, **aarch64 (ARM64)**, 20 core, RAM 121 GB.
- Kuota disk akun **15 GB lunak / 20 GB keras**. Setelah setup terpakai ±2,7 GB.
- Tanpa sudo. Semua alat ada di `~/vfx` dan bisa dihapus total dengan `rm -rf ~/vfx`.

## Toolchain (sama versi dengan laptop)

| Alat | Laptop (MSYS2) | DGX (`~/vfx/local/bin`) | Setara? |
|---|---|---|---|
| Icarus Verilog | 13.0 `v13_0` | 13.0, build dari tag `v13_0` (`dfeee90`). Labelnya "v13_0-dirty" karena build menghasilkan berkas di dalam folder source | ya, tag sama |
| Yosys | 0.66, sha `7f8fdfd` | 0.66, build dari tag `v0.66` (`86f2dde`) | ya. `7f8fdfd` adalah merge commit **tanpa perubahan berkas** di atas `86f2dde` (dicek lewat GitHub compare API) |
| Python | 3.10.11 | 3.12.3 (venv `~/vfx/venv`) | ya, menurut replay |
| `openai` | 2.20.0 | 2.20.0 | ya |

- Yosys di-build **tanpa ABC/TCL/readline/plugin**. Hakim akhir hanya memakai `proc`, `opt_clean`, `clk2fflogic`, `miter`, dan `sat`, jadi semuanya tidak dipakai.
- `FlexLexer.h` (paket `libfl-dev` tidak ada) diambil dari source flex 2.6.4, versi yang sama dengan flex di DGX. `gperf` 3.1 di-build sendiri.
- Skrip: `tools/dgx/build_tools.sh`, bisa dijalankan ulang dan melewati alat yang sudah ada.
- Berkas beku **tidak diubah**. `src/agent_c_validator.py` dan `src/final_judge.py` sudah mencari `iverilog`/`vvp`/`yosys` di PATH lebih dulu, dan path MSYS2 hanya cadangan.

## Bukti kesetaraan (27 Nov)

| Uji | Hasil |
|---|---|
| `pytest tests` di DGX | **2918 lulus** (22 detik). Sama dengan jumlah di laptop |
| Replay offline k3_dev (47), f4_ladder (120), F6 Inti (400), F6 Tier O (120), F6 Tier R (32), dari cache jawaban laptop, tanpa panggilan model | **719/719 rekaman identik** dan semua `summary.csv` identik, kecuali kolom waktu dan penanda `cached` (`tools/dgx/cmp_replay.py`) |
| Waktu replay F6 Inti | ±2,5 menit di DGX |

Ini menguji Agent A/B/C, simulasi Icarus, dan orchestrator dari ujung ke ujung. Hakim akhir (Yosys) dicek terpisah lewat uji ketahanan F6 di bawah.

## Cara pakai

1. **User** memuat kunci ke agent, sekali per sesi, di **Git Bash**. Passphrase diketik di terminal, jangan di chat:
   ```bash
   # kalau agent belum jalan (misal setelah laptop restart):
   rm -f ~/.ssh/agt.sock; ssh-agent -a ~/.ssh/agt.sock > /dev/null
   SSH_AUTH_SOCK=~/.ssh/agt.sock ssh-add -t 8h ~/.ssh/id_ed25519
   ```
   Untuk mencabut kunci: `SSH_AUTH_SOCK=~/.ssh/agt.sock ssh-add -D`.
2. Kirim kode: `bash tools/dgx/sync.sh`. **(Skrip ini belum diuji utuh; setup 27 Nov memakai langkah manual yang sama: tar + bundle + scp.)**
   - Salinan working copy laptop (tanpa `.git`, `.env`, `work/`) diekstrak **di atas** `~/vfx/VeriFix`, jadi hasil yang dibuat di DGX tetap ada.
   - Repo git di DGX diisi riwayat yang sama lewat bundle, dengan `core.autocrlf=true` seperti di laptop.
3. Jalankan di DGX dengan `PATH=$HOME/vfx/local/bin:$PATH` dan `~/vfx/venv/bin/python`. Contoh: `tools/dgx/tests.sh`, `tools/dgx/replay.sh`.
4. Ambil hasil dengan `scp` dari `~/vfx/VeriFix/results/...` ke laptop, lalu commit dari laptop. Repo resmi tetap di laptop.

## Batasan dan catatan

- **Angka resmi F1–F6 tetap dari laptop.** Waktu dinding di DGX berbeda, jadi hasil yang bergantung pada batas waktu (formal Yosys 300 detik, timeout model) bisa berbeda. Uji ketahanan F6 sengaja dibuat tanpa batas waktu dinding supaya tidak bergantung mesin.
- `.env` (kunci API) **tidak dikirim** ke DGX. Run model lewat Ollama DGX memakai `FIXER_API_KEY=ollama`.
- Temuan sampingan: di laptop, `data/injected/*.json` tersimpan dengan CRLF, padahal repo menyimpan LF (`git ls-files --eol`: `i/lf w/crlf`). Git di laptop tidak menandainya karena memakai cache stat. Isinya dibaca dengan `json`, jadi tidak berpengaruh ke hasil. DGX memakai salinan persis laptop.

## Insiden 27 Nov: RAM mesin bersama penuh

- Uji ketahanan F6 (formal tanpa batas waktu) dijalankan dengan 12 + 8 worker. Satu proses Yosys di modul X150/X400 memakan sampai **14 GB** dan terus naik, sehingga **RAM 121 GB penuh** selama beberapa menit. Mesin ini dipakai bersama (±7 user, Ollama).
- Semua proses dihentikan dalam ±20 menit sejak mulai, dan RAM kembali 116 GB bebas.
- **Aturan sejak itu:** pekerjaan berat di DGX wajib memakai batas memori per proses (`ulimit -v`), worker sedikit, dan `nice -n 19`. Contohnya `tools/dgx/robust_run.sh`: 3 worker × 16 GB, total ≤48 GB.
- `pkill -f <pola>` lewat `ssh` ikut mematikan sesi `ssh` itu sendiri, karena teks perintahnya cocok dengan pola. Pakai `pkill -x <nama>` atau PID.
