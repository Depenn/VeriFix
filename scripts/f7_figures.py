"""F7 figures (Documentation/F7/Plan.md, figures section). Every number is read from result files;
nothing is typed in by hand.

  python scripts/f7_figures.py
Output: Documentation/F7/figures/*.png and *.svg

Sources:
- results/v3/f6_inti/f6_report.json  (cells, primary comparisons, dilution curve)
- results/v3/f6_o/f6_report.json, results/v3/f6_r/f6_report.json  (Tier O / R, exploratory)
- eval/agent_a_v3_heldout_X400.json  (F3 heldout localization)
"""

from __future__ import annotations

import json
from pathlib import Path

import matplotlib

matplotlib.use("Agg")
import matplotlib.pyplot as plt  # noqa: E402

ROOT = Path(__file__).resolve().parent.parent
OUT = ROOT / "Documentation" / "F7" / "figures"

# Validated categorical palette (dataviz reference, slots 1-4, light mode). Colour follows the condition.
COND = {
    "K1": ("#257de0", "K1 no location"),
    "K3": ("#f47230", "K3 Agent A + ladder"),
    "K4": ("#00b894", "K4 oracle location"),
    "K0": ("#f2a600", "K0 regenerate module"),
}
TEXT, TEXT2, GRID = "#191919", "#666666", "#e6e6e6"
TIER_LABEL = {"S": "S\n(original)", "X150_heldout": "X150\n(~150 lines)", "X400_heldout": "X400\n(~400 lines)",
              "OS": "OS", "OX400": "OX400", "R": "R (CirFix)"}

plt.rcParams.update({
    "font.size": 10, "axes.edgecolor": GRID, "axes.labelcolor": TEXT2, "xtick.color": TEXT2, "ytick.color": TEXT2,
    "axes.spines.top": False, "axes.spines.right": False, "axes.grid": True, "grid.color": GRID, "grid.linewidth": 1,
    "axes.axisbelow": True, "text.color": TEXT, "svg.fonttype": "none",
})


def load(rel):
    return json.loads((ROOT / rel).read_text(encoding="utf-8"))


def save(fig, name):
    OUT.mkdir(parents=True, exist_ok=True)
    for ext in ("png", "svg"):
        fig.savefig(OUT / f"{name}.{ext}", dpi=200, bbox_inches="tight", facecolor="white")
    plt.close(fig)
    print("wrote", OUT / f"{name}.png")


def fig_dilution(core):
    tiers = ["S", "X150_heldout", "X400_heldout"]
    cells = {(c["tier"], c["condition"]): c for c in core["cells"]}
    fig, ax = plt.subplots(figsize=(6.4, 4.2))
    xs = range(len(tiers))
    ends = []
    for cond in ("K4", "K3", "K1", "K0"):
        col, label = COND[cond]
        pts = [(i, cells[(t, cond)]) for i, t in enumerate(tiers) if (t, cond) in cells]
        dodge = {"K4": 0.06, "K3": 0.02, "K1": -0.02, "K0": -0.06}[cond]  # keep intervals from overlapping
        x = [i + dodge for i, _ in pts]
        y = [100 * c["benar"] / c["n"] for _, c in pts]
        lo = [y_ - 100 * c["benar_ci"][0] for y_, (_, c) in zip(y, pts)]
        hi = [100 * c["benar_ci"][1] - y_ for y_, (_, c) in zip(y, pts)]
        ax.errorbar(x, y, yerr=[lo, hi], color=col, lw=2, marker="o", ms=8, mec="white", mew=2,
                    capsize=0, elinewidth=1, alpha=1, label=label, solid_capstyle="round")
        ends.append((x[-1], y[-1], label, col))
    # Direct labels at the line ends (text in text ink; a short key line carries the colour).
    ends.sort(key=lambda e: e[1])
    last_y = -99
    for x, y, label, col in ends:
        ty = max(y, last_y + 6)
        last_y = ty
        ax.plot([x + 0.06, x + 0.16], [ty, ty], color=col, lw=2, solid_capstyle="round")
        ax.text(x + 0.2, ty, label, va="center", fontsize=9, color=TEXT)
    ax.set_xticks(list(xs), [TIER_LABEL[t] for t in tiers])
    ax.set_xlim(-0.3, 2.95)
    ax.set_ylim(40, 102)
    ax.set_ylabel("Correct repairs (%)  · bars = Wilson 95%")
    n = cells[("S", "K1")]["n"]
    ml = load("Documentation/F7/tables/stats.json")["module_lengths"]  # from scripts/f7_tables.py
    med = " / ".join(f"{ml[k]['median']:.0f}" for k in ("S", "X150", "X400"))
    ax.set_title(f"Correct repairs by module length and location condition\n(F6 core, {n} held-out pairs per cell; median {med} lines)",
                 fontsize=11, loc="left", color=TEXT)
    ax.legend(loc="upper right", frameon=False, fontsize=8)
    save(fig, "f7_dilution_curve")


def fig_primary(core):
    rows = [x for x in core["primary"]]
    tiers = ["S", "X150_heldout", "X400_heldout"]
    fig, axes = plt.subplots(1, 2, figsize=(7.6, 3.4), sharey=True)
    for ax, (a, b) in zip(axes, (("K3", "K1"), ("K4", "K1"))):
        col = COND[a][0]
        for i, t in enumerate(tiers):
            r = next(x for x in rows if x["tier"] == t and x["a"] == a and x["b"] == b)
            lo, hi = r["diff_ci_cluster"]
            ax.plot([lo, hi], [i, i], color=col, lw=2, solid_capstyle="round")
            ax.plot([r["diff_points"]], [i], "o", color=col, ms=8, mec="white", mew=2)
            ax.text(hi + 1.5, i, f"{r['diff_points']:+.1f}  (p={r['mcnemar_p']:g})", va="center", fontsize=8.5, color=TEXT)
        ax.axvline(0, color=TEXT2, lw=1)
        ax.set_title(f"{a} − {b}", fontsize=10, loc="left", color=TEXT)
        ax.set_xlim(-25, 60)
        ax.set_xlabel("Difference in correct repairs (points)")
    axes[0].set_yticks(range(len(tiers)), [TIER_LABEL[t].replace("\n", " ") for t in tiers])
    axes[0].invert_yaxis()
    fig.suptitle("Planned comparisons: dot = difference, line = cluster-bootstrap 95% interval, p = exact McNemar",
                 fontsize=9.5, x=0.02, ha="left", color=TEXT2)
    save(fig, "f7_primary_comparisons")


def fig_localization(core, o, r, f3):
    s = f3["summary"]
    fig, axes = plt.subplots(1, 2, figsize=(8.2, 3.2), gridspec_kw={"width_ratios": [1.1, 1]})
    ax = axes[0]
    methods = [("random", "Random"), ("v1", "Agent A v1 (regex)"), ("direct", "Direct driver of failing output"), ("v3", "Agent A v3")]
    vals = [100 * s[k]["top1"] for k, _ in methods]
    cols = ["#c8c8c8", "#c8c8c8", "#8a8a8a", COND["K3"][0]]
    ax.barh(range(len(methods)), vals, height=0.5, color=cols)
    for i, v in enumerate(vals):
        ax.text(v + 1.5, i, f"{v:.1f}%", va="center", fontsize=9)
    ax.set_yticks(range(len(methods)), [m for _, m in methods])
    ax.set_xlim(0, 80)
    ax.set_xlabel("Top-1 fragment contains the bug (%)")
    ax.set_title(f"F3 held-out X400 (n={s['n']})", fontsize=10, loc="left")
    ax.grid(axis="y", visible=False)

    ax = axes[1]
    pk = []
    for name, rep in (("Core (old ops)", core), ("Tier O (new ops)", o), ("Tier R (CirFix)", r)):
        k3 = [c for c in rep["cells"] if c["condition"] == "K3"]
        hit, n = sum(c["top1_contains_bug"] for c in k3), sum(c["n"] for c in k3)
        pk.append((name, hit, n))
    ax.barh(range(len(pk)), [100 * h / n for _, h, n in pk], height=0.5, color=COND["K3"][0])
    for i, (_, h, n) in enumerate(pk):
        ax.text(100 * h / n + 1.5, i, f"{h}/{n}", va="center", fontsize=9)
    ax.set_yticks(range(len(pk)), [p for p, _, _ in pk])
    ax.set_xlim(0, 100)
    ax.set_xlabel("Rank-1 region contains the bug, first reply (%)")
    ax.set_title("Inside the F6 repair loop (K3 runs = pairs × tiers)", fontsize=10, loc="left")
    ax.grid(axis="y", visible=False)
    for a in axes:
        a.invert_yaxis()
    fig.tight_layout()
    save(fig, "f7_localization")


def main():
    core = load("results/v3/f6_inti/f6_report.json")
    o = load("results/v3/f6_o/f6_report.json")
    r = load("results/v3/f6_r/f6_report.json")
    f3 = load("eval/agent_a_v3_heldout_X400.json")
    fig_dilution(core)
    fig_primary(core)
    fig_localization(core, o, r, f3)


if __name__ == "__main__":
    main()
