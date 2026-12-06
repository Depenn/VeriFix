"""Grafik K0-K4 (% lolos testbench vs % benar) untuk Documentation/README.md.

Angka disalin dari Documentation/F7/tables/t2_core_cells.md (F6 resmi, N = 40 per sel).
K2 tidak punya angka: dicoret sebelum run F6 (lihat laporan §5.1).
K0 hanya dijalankan di Tier S.

    python scripts/readme_k_chart.py
"""
from pathlib import Path

import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt

N = 40
# tier -> cond -> (pass_tb, correct); None = tidak dijalankan
DATA = {
    "S (median 38 baris)": {"K0": (25, 25), "K1": (37, 36), "K2": None, "K3": (37, 36), "K4": (39, 39)},
    "X150 (median 171 baris)": {"K0": None, "K1": (28, 28), "K2": None, "K3": (30, 30), "K4": (37, 36)},
    "X400 (median 443 baris)": {"K0": None, "K1": (27, 27), "K2": None, "K3": (28, 28), "K4": (33, 32)},
}
CONDS = ["K0", "K1", "K2", "K3", "K4"]
LABELS = ["K0\nregenerate", "K1\nno location", "K2\nregex\n(dicoret)", "K3\nAgent A v3", "K4\noracle"]

out = Path(__file__).resolve().parents[1] / "Documentation" / "readme_figures"
out.mkdir(exist_ok=True)

fig, axes = plt.subplots(1, 3, figsize=(15, 5), sharey=True)
w = 0.38
for ax, (tier, cells) in zip(axes, DATA.items()):
    for i, c in enumerate(CONDS):
        cell = cells[c]
        if cell is None:
            ax.text(i, 3, "tidak\ndijalankan", ha="center", va="bottom", fontsize=8, color="#888")
            continue
        p, k = (100 * v / N for v in cell)
        ax.bar(i - w / 2, p, w, color="#9ecae1", label="Lolos testbench" if i == 1 else None)
        ax.bar(i + w / 2, k, w, color="#08519c", label="Benar (hakim akhir)" if i == 1 else None)
        ax.text(i - w / 2, p + 1, f"{p:.1f}", ha="center", fontsize=8)
        ax.text(i + w / 2, k + 1, f"{k:.1f}", ha="center", fontsize=8, fontweight="bold")
    ax.set_xticks(range(len(CONDS)), LABELS, fontsize=8)
    ax.set_title(tier)
    ax.set_ylim(0, 110)
    ax.set_xlim(-0.6, 4.6)
    ax.grid(axis="y", alpha=0.3)
axes[0].set_ylabel("% dari 40 pasangan")
axes[2].legend(loc="upper left", fontsize=8)
fig.suptitle("F6 held-out: lolos vs benar per kondisi (Qwen3.8 27B, 5 balasan, N = 40 per sel)")
fig.tight_layout()
fig.savefig(out / "k_pass_correct.png", dpi=150)
print(out / "k_pass_correct.png")
