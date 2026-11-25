# results/

Diberi label 25 November 2026 (Blueprint v3, fase F0).

## `v3/`: hasil resmi v3

Semua run Blueprint v3 ditulis di bawah `results/v3/`. `scripts/run_pipeline.py` menolak menulis ke sana kalau
`FIXER_BACKEND` bukan `http` (`src/official_run.py`, `tests/test_official_run.py`).

## Semua folder dan berkas lain: arsip v1

Hasil pipeline v1 (Agent A regex, Agent B menulis ulang modul). **Tidak digabung dengan hasil v3.** Folder-folder ini
tidak dipindah, karena perintah "Cara cek" di `VERIFIX-FACTS.md` menunjuk ke path-nya.

| Folder | Isi | Catatan |
|---|---|---|
| `gate2`, `gate2_replay2`, `gate2_stress*`, `gate2_diag_prob116` | GATE 2 (6 Nov) | Tidak bisa dibuktikan bebas kebocoran (FACTS §6d) |
| `gate2_sandbox` | GATE 2 ulang lewat `cli_sandbox`, dijeda 21/30 | Tidak dilanjutkan |
| `phase8` | Fase 8, dijeda 34/40 | Jangan dikutip, jangan `--resume` |
| `verify_*`, `e2e_specfix`, `leak_ablation`, `sandbox_smoke` | Uji kecil fase 5–7 | Sampel kecil, dipilih |
| `compare_cli`, `compare_http`, `or_free/` | Pemilihan mesin 10 Nov | Bukan akurasi |
| `dgx_smoke`, `dgx/compare_qwen38`, `dgx_compare_qwen38.log` | Pemilihan mesin 25 Nov (Qwen3.8 di DGX) | Bukan akurasi; pipeline v1 |
| berkas `fix_*`/`orch_*` di akar | Run lama tanpa `--out` | |
