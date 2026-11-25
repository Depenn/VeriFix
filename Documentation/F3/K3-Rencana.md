# Uji K3 cepat (dev): apakah Agent A v3 menutup selisih K1 → K4?

Ditulis 25 November 2026, **sebelum** run. Disetujui user. Tidak ada di blueprint; tujuannya mengarahkan F4, bukan klaim riset.

## Pertanyaan

Di 47 pasangan X400 dev, K1 (tanpa lokasi) lolos 41 dan K4 (lokasi sempurna) lolos 46. Berapa yang lolos kalau lokasinya dari Agent A v3 (K3)?

## Aturan

- **Sampel:** 47 pasangan X400 = `eval/f1_pairs.txt` (20) + `eval/f1_ext_pairs.txt` (27). Semua dev.
- **Yang sama dengan F1:** model (`qwen3.8:latest`, digest `aaee06c39dcf`), thinking mati, seed 42, temperatur 0, format edit, guard v2, anggaran 5 jawaban, aturan hitung.
- **Agent A v3 yang dibekukan** (commit `50072b9`, bobot dari `eval/agent_a_v3_freeze.json`).
  - Masukan: kode terbaik saat itu + log simulasi lengkapnya.
  - Dihitung ulang setiap kali ada edit yang diterima tapi belum PASS, karena kode dan log berubah.
- **Tangga menurut jumlah jawaban yang sudah dipakai** (`K3_STAGE_BY_CALLS` di `src/repair_v3.py`):

| Jawaban ke- | Anak tangga | Yang boleh diedit |
|---|---|---|
| 1–2 | 1 | Fragmen peringkat 1 |
| 3 | 2 | Tiga fragmen teratas |
| 4 | 3 | Seluruh kandidat (irisan kerucut output gagal) |
| 5 | 4 | Seluruh modul (kalimat sama dengan K1) |

- **Prompt:** sama dengan K4. Bedanya hanya kalimat lokasi, yaitu "the bug is most likely inside lines a-b" atau "…inside one of these line ranges: …", karena lokasi dari Agent A tidak pasti.
- **Seri di peringkat 1** dipecah berdasarkan posisi baris (urutan `localize_v3`). Jumlah fragmen yang seri dicatat per jawaban (`top1_ties`).
- **Hasil:** `results/v3/k3_dev/`.

## Yang dilaporkan

- Lolos K3 dibandingkan dengan K1 dan K4 yang sudah ada (pasangan sama).
- McNemar eksak K3 vs K1 dan K3 vs K4.
- PASS di jawaban pertama.
- Anak tangga tempat PASS tercapai.
- Hakim akhir F2.

Semua perbandingan eksploratif (dev, N = 47).

## Bagaimana hasilnya dipakai

Tidak ada gerbang. Hasilnya dipakai untuk merancang tangga F4 (misalnya berapa jawaban per anak tangga) dan dicatat apa adanya. Kalau K3 ≈ K1, itu juga temuan: lokalisasi otomatis yang ada belum cukup untuk model ini.

## Perintah

```
python scripts/run_f1.py --pairs-file eval/k3_dev_pairs.txt --out results/v3/k3_dev --tiers X400 --conditions K3
python scripts/f1_report.py --out results/v3/k3_dev
```
