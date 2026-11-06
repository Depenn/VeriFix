"""Membuat gambar PNG untuk slide dari laporan Perbaikan Validitas (2 Nov 2026).

Jalankan dari root repo:  python "Documentation/Perbaikan Validitas/gambar/buat_gambar.py"

Angka diambil dari:
  - results/audit_validator.csv            (masalah #3, dibaca langsung)
  - results/leak_ablation/summary.csv      (masalah #1, dibaca langsung)
  - output `python eval/localizer_eval.py`  (masalah #2, disalin di AGENT_A_* di bawah,
    dijalankan ulang 5 Nov 2026, identik dengan VERIFIX-FACTS.md §5)
"""
import collections
import csv
from pathlib import Path

import matplotlib

matplotlib.use("Agg")
import matplotlib.pyplot as plt
from matplotlib.patches import FancyArrowPatch, FancyBboxPatch, Rectangle

ROOT = Path(__file__).resolve().parents[3]
OUT = Path(__file__).resolve().parent

# ---------- gaya ----------
SURF = "#ffffff"
INK, INK2, MUTED = "#0b0b0b", "#52514e", "#898781"
GRID, AXIS = "#e1e0d9", "#c3c2b7"
BLUE, BLUE_L, BLUE_XL = "#2a78d6", "#86b6ef", "#cde2fb"
ORANGE, AQUA, YELLOW = "#eb6834", "#1baf7a", "#eda100"
GRAY = "#c3c2b7"
RED, RED_BG = "#d03b3b", "#fbeaea"
GREEN, GREEN_TXT, GREEN_BG = "#0ca30c", "#006300", "#e8f5e8"
CODE_BG = "#f4f4f1"

plt.rcParams.update({
    "font.family": ["Segoe UI", "Segoe UI Symbol", "DejaVu Sans"],
    "font.size": 13,
    "axes.edgecolor": AXIS,
    "axes.labelcolor": INK2,
    "xtick.color": MUTED,
    "ytick.color": INK2,
    "axes.spines.top": False,
    "axes.spines.right": False,
    "figure.facecolor": SURF,
    "axes.facecolor": SURF,
    "savefig.facecolor": SURF,
})
MONO = ["Consolas", "DejaVu Sans Mono"]
W, H = 13.333, 7.5  # 16:9


def pct(x, d=1):
    return f"{x:.{d}f}".replace(".", ",") + "%"


def num(x, d=3):
    return f"{x:.{d}f}".replace(".", ",")


def new_fig(title, subtitle=None, source=None):
    fig = plt.figure(figsize=(W, H))
    fig.text(0.04, 0.935, title, fontsize=24, fontweight="semibold", color=INK, va="baseline")
    if subtitle:
        fig.text(0.04, 0.885, subtitle, fontsize=14.5, color=INK2, va="baseline")
    if source:
        fig.text(0.04, 0.03, source, fontsize=10.5, color=MUTED)
    return fig


def save(fig, name):
    fig.savefig(OUT / name, dpi=150)
    plt.close(fig)
    print("  ", name)


def box(ax, x, y, w, h, fc, text="", ec="none", fs=13, color=INK, weight="normal",
        ha="center", lw=1.2, family=None, r=0.012, ls="-"):
    p = FancyBboxPatch((x, y), w, h, boxstyle=f"round,pad=0,rounding_size={r}",
                       fc=fc, ec=ec, lw=lw, ls=ls, transform=ax.transAxes)
    ax.add_patch(p)
    if text:
        tx = x + w / 2 if ha == "center" else x + 0.012
        ax.text(tx, y + h / 2, text, ha=ha, va="center", fontsize=fs, color=color,
                fontweight=weight, family=family, transform=ax.transAxes, linespacing=1.35)
    return p


def arrow(ax, x1, y1, x2, y2, color=MUTED, lw=1.8, style="-|>", ms=16):
    ax.add_patch(FancyArrowPatch((x1, y1), (x2, y2), arrowstyle=style, mutation_scale=ms,
                                 color=color, lw=lw, transform=ax.transAxes))


def canvas(fig, rect=(0.04, 0.08, 0.92, 0.78)):
    ax = fig.add_axes(rect)
    ax.set_xlim(0, 1)
    ax.set_ylim(0, 1)
    ax.axis("off")
    return ax


def hgrid(ax, axis="x"):
    ax.grid(axis=axis, color=GRID, lw=1)
    ax.set_axisbelow(True)
    ax.tick_params(length=0)


# ---------- data ----------
def load_audit():
    rows = list(csv.DictReader(open(ROOT / "results/audit_validator.csv", encoding="utf-8")))
    total = collections.Counter(r["operator"] for r in rows)
    fp = collections.Counter(r["operator"] for r in rows if r["old_verdict"] == "PASS")
    new_fp = sum(r["new_verdict"] == "PASS" for r in rows)
    probs = {r["pair"].split("__")[0] for r in rows if r["old_verdict"] == "PASS"}
    return rows, total, fp, new_fp, len(probs)


def load_ablation():
    return list(csv.DictReader(open(ROOT / "results/leak_ablation/summary.csv", encoding="utf-8")))


# dari `python eval/localizer_eval.py` (bagian "per split")
AGENT_A_SPLIT = {  # (top1 %, top3 %, mrr)
    "dev": {"Agent A": (68.8, 89.5, 0.805), "Tanpa aturan khusus-operator": (30.3, 61.3, 0.465),
            "Tebak acak": (27.0, 54.3, 0.458)},
    "heldout": {"Agent A": (48.9, 71.7, 0.620), "Tanpa aturan khusus-operator": (9.6, 29.8, 0.243),
                "Tebak acak": (5.8, 16.6, 0.188)},
}
N_DEV, N_HELD = 465, 272
# heldout per operator: n, top1, top3
AGENT_A_HELD_OP = {
    "case_value": (31, 15, 30), "cmp_flip": (59, 0, 7), "if_negate": (68, 53, 68),
    "logic_invert": (54, 43, 54), "nonblocking_to_blocking": (4, 1, 4), "op_swap": (25, 0, 3),
    "posedge_to_negedge": (26, 16, 24), "width_truncate": (5, 5, 5),
}
TESTS_BEFORE = {"test_inject_operators.py": 15, "test_localizer.py": 9}
TESTS_AFTER = {**TESTS_BEFORE, "test_spec_no_leak.py": 741, "test_validator_verdict.py": 2}


# =====================================================================
def fig_peta_masalah():
    fig = new_fig("Tiga masalah validitas, satu di tiap agent",
                  "Klaim VeriFix hanya sah kalau ketiga syarat ini terpenuhi. Audit 2 Nov 2026 menemukan ketiganya dilanggar.")
    ax = canvas(fig, (0.04, 0.06, 0.92, 0.79))
    cols = [  # x pusat, agent, syarat, masalah, perbaikan, pengaman
        (0.30, "Agent A · Localizer",
         "Akurasi lokalisasi diukur pada\ndata yang belum pernah dilihat",
         "#2  Aturan disetel DAN diuji\npada soal yang sama (Prob001–127)",
         "Split dev / heldout, baseline acak,\nvarian tanpa aturan khusus;\naturan dibekukan",
         "eval/localizer_eval.py"),
        (0.57, "Agent B · Fixer (AI)",
         "AI tidak diberi tahu\njawabannya",
         "#1  \"Spesifikasi\" yang dikirim ke AI\n= deskripsi bug (kunci jawaban)",
         "src/spec.py → spesifikasi asli\nVerilogEval, tanpa fallback",
         "tests/test_spec_no_leak.py\n(741 test)"),
        (0.84, "Agent C · Validator",
         "Hakim (simulator) menilai\ndengan benar",
         "#3  Kode yang masih salah\nbisa dinilai PASS",
         "PASS hanya jika baris\n\"Mismatches: 0 in N samples\"",
         "tests/test_validator_verdict.py"),
    ]
    cw = 0.25
    rows = [("Syarat", 0.70, 0.13), ("Masalah", 0.52, 0.14), ("Perbaikan", 0.31, 0.16), ("Pengaman", 0.15, 0.11)]
    # header pipeline
    for i, (cx, agent, *_rest) in enumerate(cols):
        box(ax, cx - cw / 2, 0.88, cw, 0.09, BLUE, agent, fs=15, color="white", weight="semibold")
        if i < 2:
            arrow(ax, cx + cw / 2 + 0.003, 0.925, cols[i + 1][0] - cw / 2 - 0.003, 0.925, color=INK2)
    for label, y, h in rows:
        ax.text(0.0, y + h / 2, label, fontsize=15, fontweight="semibold", color=INK2, va="center")
    for cx, _agent, syarat, masalah, perbaikan, pengaman in cols:
        x = cx - cw / 2
        box(ax, x, 0.70, cw, 0.13, "#f3f2ee", syarat, fs=13, color=INK)
        box(ax, x, 0.52, cw, 0.14, RED_BG, "", ec=RED, lw=1.4)
        ax.text(cx, 0.59, masalah, ha="center", va="center", fontsize=13, color=INK,
                fontweight="semibold", transform=ax.transAxes, linespacing=1.35)
        box(ax, x, 0.31, cw, 0.16, GREEN_BG, "", ec=GREEN, lw=1.4)
        ax.text(cx, 0.39, perbaikan, ha="center", va="center", fontsize=13, color=INK,
                transform=ax.transAxes, linespacing=1.35)
        arrow(ax, cx, 0.515, cx, 0.475, color=MUTED, ms=12)
        box(ax, x, 0.15, cw, 0.11, "white", pengaman, ec=AXIS, fs=12, color=INK2, family=MONO)
    ax.text(0.0, 0.03, "Urutan nomor mengikuti laporan. #1 dan #2 ditemukan saat audit dokumen; "
            "#3 ditemukan saat menguji perbaikan #1.", fontsize=12, color=MUTED)
    save(fig, "01_peta_tiga_masalah.png")


def fig_kebocoran_alur():
    fig = new_fig("Masalah #1: spesifikasi untuk Agent B membocorkan jenis bug",
                  "Contoh Prob012 (gerbang XNOR). Field description ditulis oleh mesin suntik bug, jadi isinya kunci jawaban.")
    ax = canvas(fig, (0.04, 0.07, 0.92, 0.78))
    lanes = [
        ("SEBELUM", 0.56, RED, RED_BG,
         ("File pasangan bug", "description:\n\"assign dibalik dengan\noperator NOT\""),
         ("scripts/run_pipeline.py", "mengirim description\nsebagai \"spesifikasi\""),
         ("Prompt ke AI", "Spesifikasi:\n\"assign dibalik dengan\noperator NOT\""),
         "✗  AI diberi tahu jenis bug-nya"),
        ("SESUDAH", 0.10, GREEN, GREEN_BG,
         ("Dataset/Verilog-eval/\nProb012_prompt.txt", "spesifikasi asli\ndari VerilogEval"),
         ("src/spec.py · load_spec()", "tanpa fallback:\nfile hilang → error,\nbukan diam-diam bocor"),
         ("Prompt ke AI", "Spesifikasi:\n\"The module should\nimplement an XNOR gate.\""),
         "✓  AI hanya tahu apa yang harus dibuat"),
    ]
    xs = [0.10, 0.385, 0.67]
    bw, bh = 0.25, 0.30
    for name, y, col, bg, b1, b2, b3, verdict in lanes:
        ax.text(0.0, y + bh + 0.04, name, fontsize=15, fontweight="bold", color=col)
        ax.text(0.10, y + bh + 0.04, verdict, fontsize=14, color=INK, fontweight="semibold")
        for i, (x, (head, body)) in enumerate(zip(xs, (b1, b2, b3))):
            last = i == 2
            box(ax, x, y, bw, bh, bg if last else "#f6f5f2", "", ec=col if last else AXIS,
                lw=1.6 if last else 1)
            ax.text(x + bw / 2, y + bh - 0.06, head, ha="center", va="center", fontsize=13,
                    fontweight="semibold", color=INK, family=MONO if "/" in head or "." in head else None,
                    transform=ax.transAxes, linespacing=1.2)
            ax.text(x + bw / 2, y + bh * 0.38, body, ha="center", va="center", fontsize=13,
                    color=INK2, transform=ax.transAxes, linespacing=1.35)
            if i < 2:
                arrow(ax, x + bw + 0.004, y + bh / 2, xs[i + 1] - 0.004, y + bh / 2, color=INK2)
        ax.add_patch(Rectangle((0.0, y), 0.006, bh, color=col, transform=ax.transAxes))
    ax.text(0.0, 0.02, "Diperiksa juga: operator dan bug_line hanya dipakai untuk label/log, tidak pernah masuk ke prompt.",
            fontsize=12, color=MUTED)
    save(fig, "02_masalah1_alur_kebocoran.png")


def fig_ablation():
    rows = load_ablation()
    by = collections.defaultdict(dict)
    order = []
    for r in rows:
        if r["pair"] not in order:
            order.append(r["pair"])
        by[r["pair"]][r["condition"]] = r
    n_pass = {c: sum(by[p][c]["status"] == "PASS" for p in order) for c in ("leaky", "real")}
    n_new = {c: sum(int(by[p][c]["api_calls"]) for p in order) for c in ("leaky", "real")}

    fig = new_fig("Masalah #1: seberapa besar efek bocoran?",
                  "10 pasangan acak (seed 42), masing-masing dijalankan dua kali: dengan spec bocor dan dengan spec asli.",
                  "Sumber: results/leak_ablation/summary.csv · scripts/leak_ablation.py --pairs 10 --seed 42")
    ax = canvas(fig, (0.04, 0.09, 0.92, 0.76))
    top, rh = 0.90, 0.083
    cx = {"leaky": 0.53, "real": 0.69}
    xop = 0.30
    ax.text(0.0, top + 0.03, "Pasangan bug", fontsize=13, color=MUTED, fontweight="semibold")
    ax.text(xop, top + 0.03, "Operator", fontsize=13, color=MUTED, fontweight="semibold")
    ax.text(cx["leaky"], top + 0.03, "Spec bocor\n(perilaku lama)", fontsize=13, color=MUTED,
            fontweight="semibold", ha="center", va="bottom", linespacing=1.2)
    ax.text(cx["real"], top + 0.03, "Spec asli\n(perilaku sekarang)", fontsize=13, color=INK,
            fontweight="semibold", ha="center", va="bottom", linespacing=1.2)
    for i, p in enumerate(order):
        y = top - (i + 1) * rh
        prob, rest = p.split("__")[0], p.split("__")[1]
        short = prob.split("_", 1)
        ax.text(0.0, y + rh / 2, short[0], fontsize=13, color=INK, va="center", fontweight="semibold")
        ax.text(0.085, y + rh / 2, short[1] if len(short) > 1 else "", fontsize=12.5, color=INK2,
                va="center", family=MONO)
        ax.text(xop, y + rh / 2, rest, fontsize=12.5, color=INK2, va="center", family=MONO)
        ax.plot([0, 0.775], [y, y], color=GRID, lw=1, transform=ax.transAxes)
        for c in ("leaky", "real"):
            r = by[p][c]
            ok = r["status"] == "PASS"
            box(ax, cx[c] - 0.06, y + 0.012, 0.12, rh - 0.024, GREEN_BG if ok else RED_BG,
                ("✓ PASS" if ok else "✗ " + r["status"]), fs=12.5,
                color=GREEN_TXT if ok else RED, weight="semibold")
            if int(r["api_calls"]):
                ax.plot(cx[c] + 0.075, y + rh / 2, "o", ms=7, color=BLUE, transform=ax.transAxes)
    yb = top - 11 * rh + 0.02
    ax.text(0.0, yb, "Total", fontsize=15, fontweight="semibold", color=INK, va="center")
    for c in ("leaky", "real"):
        ax.text(cx[c], yb, f"{n_pass[c]}/10", fontsize=20, fontweight="semibold", color=INK,
                ha="center", va="center")
    nx = 0.81
    ax.plot(nx + 0.008, 0.80, "o", ms=8, color=BLUE, transform=ax.transAxes)
    ax.text(nx + 0.025, 0.80, f"= panggilan AI baru\n   (bocor {n_new['leaky']}, asli {n_new['real']})",
            fontsize=12.5, color=INK2, va="center", linespacing=1.3)
    ax.text(nx, 0.70, "Sisanya diambil dari\nreplay cache, tetapi\ndinilai ulang oleh Agent C\nyang sudah diperbaiki\n(0 mismatch).",
            fontsize=12.5, color=MUTED, va="top", linespacing=1.35)
    ax.text(nx, 0.36, "Kesimpulan: di sampel ini\nbocoran tidak mengubah\nhasil. Tapi 10 pasangan\nterlalu kecil untuk bilang\nefeknya = 0 secara umum.",
            fontsize=12.5, color=INK, va="top", linespacing=1.35, fontweight="semibold")
    save(fig, "03_masalah1_eksperimen_bocoran.png")


def fig_split():
    fig = new_fig("Masalah #2: data dibagi jadi dev dan heldout",
                  "Soal Prob128–156 sempat hilang dari repo saat aturan Agent A disusun, jadi aturan belum pernah \"melihat\" soal itu.",
                  "Sumber: eval/localizer_eval.py (bagian \"per split\") · total 737 pasangan bug dari 156 soal")
    ax = canvas(fig, (0.04, 0.10, 0.92, 0.74))
    tot = N_DEV + N_HELD
    x0, L, y, h = 0.0, 1.0, 0.56, 0.17
    wd = L * N_DEV / tot
    gap = 0.004
    box(ax, x0, y, wd - gap, h, GRAY, "", r=0.008)
    box(ax, x0 + wd + gap, y, L - wd - gap, h, BLUE, "", r=0.008)
    ax.text(x0 + 0.02, y + h / 2, f"dev · {N_DEV} pasangan ({pct(100 * N_DEV / tot, 0)})",
            fontsize=17, color=INK, va="center", fontweight="semibold")
    ax.text(x0 + wd + 0.02, y + h / 2, f"heldout · {N_HELD} pasangan ({pct(100 * N_HELD / tot, 0)})",
            fontsize=17, color="white", va="center", fontweight="semibold")
    ax.text(x0, y + h + 0.05, "Prob001 – Prob127", fontsize=15, color=INK2, family=MONO)
    ax.text(x0 + wd + gap, y + h + 0.05, "Prob128 – Prob156", fontsize=15, color=INK2, family=MONO)
    ax.text(x0, y - 0.07, "Dipakai untuk menyusun skor aturan Agent A\n"
            "(docstring lama: \"62/62 if_negate, 63/106 case_value ...\"\n= persis isi dataset versi 460 pasangan)",
            fontsize=13.5, color=INK2, va="top", linespacing=1.4)
    ax.text(x0 + wd + gap, y - 0.07, "Belum pernah dilihat saat aturan disusun\n→ inilah angka resmi Agent A",
            fontsize=13.5, color=INK, va="top", linespacing=1.4, fontweight="semibold")
    box(ax, x0, 0.04, 1.0, 0.17, "#f3f2ee", "", r=0.01)
    ax.text(x0 + 0.02, 0.125, "Analogi: dulu soal ujian dibuat dari kunci jawaban yang sudah dilihat.\n"
            "Sekarang aturan Agent A dibekukan, supaya data heldout tidak ikut \"bocor\" lewat tuning berikutnya.",
            fontsize=14, color=INK2, va="center", linespacing=1.5)
    save(fig, "04_masalah2_split_dev_heldout.png")


def fig_akurasi():
    d = AGENT_A_SPLIT["heldout"]
    names = list(d)
    fig = new_fig("Masalah #2: akurasi resmi Agent A (heldout, 272 pasangan)",
                  "Agent A jauh di atas tebak acak, tetapi hampir semua kemampuannya berasal dari aturan khusus-operator.",
                  "Sumber: python eval/localizer_eval.py · Top-k = baris bug asli ada di k tebakan teratas · MRR = rata-rata 1/peringkat")
    fig.texts[-1].set_y(0.025)
    metrics = [("Top-1", 0, 100, True), ("Top-3", 1, 100, True), ("MRR", 2, 1, False)]
    for k, (mname, idx, xmax, is_pct) in enumerate(metrics):
        ax = fig.add_axes((0.27 + k * 0.24, 0.20, 0.19, 0.59))
        vals = [d[n][idx] for n in names]
        ys = list(range(len(names)))[::-1]
        colors = [BLUE, GRAY, GRAY]
        ax.barh(ys, vals, height=0.5, color=colors)
        for yy, v in zip(ys, vals):
            ax.text(v + xmax * 0.03, yy, pct(v) if is_pct else num(v), va="center", fontsize=15,
                    color=INK, fontweight="semibold" if yy == ys[0] else "normal")
        ax.set_xlim(0, xmax * 1.05)
        ax.set_ylim(-0.6, len(names) - 0.4)
        ax.set_title(mname, loc="left", fontsize=17, fontweight="semibold", color=INK, pad=12)
        ax.set_yticks(ys)
        ax.set_yticklabels(names if k == 0 else [""] * len(names), fontsize=14)
        if k == 0:
            ax.get_yticklabels()[0].set_fontweight("semibold")
            ax.get_yticklabels()[0].set_color(INK)
        ticks = [0, 50, 100] if is_pct else [0, 0.5, 1]
        ax.set_xticks(ticks)
        ax.set_xticklabels([f"{t}%" for t in ticks] if is_pct else ["0", "0,5", "1"], fontsize=11)
        hgrid(ax)
        ax.spines["left"].set_color(AXIS)
        ax.spines["bottom"].set_visible(False)
    fig.text(0.04, 0.085, "•  ≈8× lebih baik dari tebak acak di Top-1 (48,9% vs 5,8%); target Top-3 55–70% tercapai (71,7%).\n"
             "•  Tanpa aturan khusus-operator, Top-1 tinggal 9,6%, hampir setara tebak acak → Agent A = detektor pola bug yang sudah dikenal.",
             fontsize=13, color=INK2, linespacing=1.5)
    save(fig, "05_masalah2_akurasi_heldout.png")


def fig_dev_vs_heldout():
    fig = new_fig("Masalah #2: dari angka dev ke angka jujur",
                  "Di Top-1 semua konfigurasi turun ±20 poin, termasuk tebak acak: modul heldout rata-rata lebih besar, jadi lebih sulit.",
                  "Sumber: python eval/localizer_eval.py (per split) · dev N=465, heldout N=272")
    series = [("Agent A", BLUE), ("Tanpa aturan khusus-operator", ORANGE), ("Tebak acak", MUTED)]
    for k, (mname, idx) in enumerate([("Top-1", 0), ("Top-3", 1)]):
        ax = fig.add_axes((0.08 + k * 0.37, 0.17, 0.26, 0.62))
        for name, col in series:
            a, b = AGENT_A_SPLIT["dev"][name][idx], AGENT_A_SPLIT["heldout"][name][idx]
            ax.plot([0, 1], [a, b], color=col, lw=2.5, solid_capstyle="round", zorder=2)
            ax.plot([0, 1], [a, b], "o", ms=10, color=col, mec=SURF, mew=2, zorder=3)
            # geser label yang berdekatan supaya tidak bertumpuk
            da = {"Tanpa aturan khusus-operator": 2.2, "Tebak acak": -2.2}.get(name, 0) if idx == 0 else 0
            db = {"Tanpa aturan khusus-operator": 1.8, "Tebak acak": -1.8}.get(name, 0) if idx == 0 else 0
            ax.text(-0.06, a + da, pct(a), ha="right", va="center", fontsize=13, color=INK2)
            ax.text(1.06, b + db, pct(b), ha="left", va="center", fontsize=13,
                    color=INK, fontweight="semibold" if name == "Agent A" else "normal")
        ax.set_xlim(-0.35, 1.35)
        ax.set_ylim(0, 100)
        ax.set_xticks([0, 1])
        ax.set_xticklabels(["dev\n(dipakai menyusun)", "heldout\n(angka resmi)"], fontsize=13, color=INK2)
        ax.set_yticks([0, 25, 50, 75, 100])
        ax.set_yticklabels(["0%", "25%", "50%", "75%", "100%"], fontsize=11)
        ax.set_title(mname, loc="left", fontsize=17, fontweight="semibold", color=INK, pad=12)
        hgrid(ax, "y")
        ax.spines["left"].set_visible(False)
        ax.spines["bottom"].set_color(AXIS)
    # legend
    lx, ly = 0.79, 0.72
    for i, (name, col) in enumerate(series):
        y = ly - i * 0.06
        fig.add_artist(plt.Line2D([lx, lx + 0.025], [y, y], color=col, lw=3, transform=fig.transFigure))
        fig.text(lx + 0.032, y, name.replace(" khusus-operator", "\nkhusus-operator"),
                 fontsize=12.5, color=INK2, va="center", linespacing=1.2)
    r_dev = AGENT_A_SPLIT["dev"]["Agent A"][0] / AGENT_A_SPLIT["dev"]["Tebak acak"][0]
    r_held = AGENT_A_SPLIT["heldout"]["Agent A"][0] / AGENT_A_SPLIT["heldout"]["Tebak acak"][0]
    fig.text(lx, 0.47, "Rasio Agent A ÷ acak (Top-1)", fontsize=12.5, color=MUTED, va="top")
    fig.text(lx, 0.42, "dev", fontsize=15, color=INK2, va="top")
    fig.text(lx + 0.09, 0.42, f"{num(r_dev, 1)}×", fontsize=15, color=INK2, va="top")
    fig.text(lx, 0.37, "heldout", fontsize=15, color=INK, va="top", fontweight="semibold")
    fig.text(lx + 0.09, 0.37, f"{num(r_held, 1)}×", fontsize=15, color=INK, va="top", fontweight="semibold")
    fig.text(lx, 0.29, "Penurunan bukan cuma\nkarena overfitting.\nKarena itu perbandingan\n"
             "selalu dalam split\nyang sama.", fontsize=12.5, color=INK2, va="top", linespacing=1.35)
    save(fig, "06_masalah2_dev_vs_heldout.png")


def fig_per_operator_A():
    items = sorted(AGENT_A_HELD_OP.items(), key=lambda kv: (kv[1][1] / kv[1][0], kv[1][2] / kv[1][0]))
    fig = new_fig("Masalah #2: Agent A per jenis bug (heldout)",
                  "Kuat di pola yang punya aturan khusus; buta di cmp_flip dan op_swap (0 kasus benar di Top-1).",
                  "Sumber: python eval/localizer_eval.py (heldout per operator) · n kecil (≤ 5) = angka tidak stabil")
    ax = fig.add_axes((0.30, 0.13, 0.52, 0.62))
    ys = range(len(items))
    for yy, (op, (n, t1, t3)) in zip(ys, items):
        weak = t1 == 0
        ax.barh(yy, 100 * t3 / n, height=0.56, color=BLUE_XL)
        ax.barh(yy, 100 * t1 / n, height=0.56, color=BLUE)
        ax.text(102, yy, f"{pct(100 * t1 / n, 0)}  ·  {pct(100 * t3 / n, 0)}", va="center",
                fontsize=13, color=RED if weak else INK, fontweight="semibold" if weak else "normal")
    ax.set_yticks(list(ys))
    ax.set_yticklabels([f"{op}   (n={v[0]})" for op, v in items], fontsize=13, family=MONO)
    for lbl, (op, v) in zip(ax.get_yticklabels(), items):
        if v[1] == 0:
            lbl.set_color(RED)
    ax.set_xlim(0, 100)
    ax.set_xticks([0, 25, 50, 75, 100])
    ax.set_xticklabels(["0%", "25%", "50%", "75%", "100%"], fontsize=11)
    hgrid(ax)
    ax.spines["left"].set_color(AXIS)
    ax.spines["bottom"].set_visible(False)
    fig.text(0.832, 0.765, "Top-1 · Top-3", fontsize=12.5, color=MUTED)
    # legend
    for i, (lab, col) in enumerate([("Top-1 (tebakan pertama benar)", BLUE), ("Top-3 (benar di 3 teratas)", BLUE_XL)]):
        x = 0.30 + i * 0.27
        fig.add_artist(Rectangle((x, 0.798), 0.018, 0.024, color=col, transform=fig.transFigure))
        fig.text(x + 0.025, 0.810, lab, fontsize=12.5, color=INK2, va="center")
    save(fig, "07_masalah2_per_operator_heldout.png")


def fig_log_prob058():
    fig = new_fig("Masalah #3: kenapa Agent C lama bisa salah menilai",
                  "Log simulasi Prob058: modul dengan 3 output, hanya 1 yang rusak.")
    ax = canvas(fig, (0.04, 0.06, 0.92, 0.79))
    lines = [
        ("Hint: Output 'out_assign' has 219 mismatches. First mismatch occurred at time 5.", RED_BG),
        ("Hint: Output 'out_always_comb' has no mismatches.", "#fff4d6"),
        ("Hint: Output 'out_always_ff' has no mismatches.", None),
        ("Mismatches: 219 in 219 samples", GREEN_BG),
    ]
    bx, bw, top, lh = 0.0, 0.64, 0.86, 0.11
    box(ax, bx, top - len(lines) * lh - 0.05, bw, len(lines) * lh + 0.07, CODE_BG, "", r=0.01)
    ys = []
    for i, (t, hl) in enumerate(lines):
        y = top - (i + 1) * lh + 0.01
        ys.append(y + lh / 2 - 0.01)
        if hl:
            ax.add_patch(Rectangle((bx + 0.008, y - 0.005), bw - 0.016, lh - 0.012, color=hl,
                                   transform=ax.transAxes))
        ax.text(bx + 0.02, ys[-1], t, fontsize=12.2, family=MONO, color=INK, va="center")
    # anotasi kanan
    ax.text(0.68, ys[1] + 0.04, "ATURAN LAMA", fontsize=13, fontweight="bold", color=RED)
    ax.text(0.68, ys[1] - 0.02, "PASS kalau log memuat \"no mismatches\"\n→ ketemu di baris 2 → PASS  ✗",
            fontsize=13, color=INK, va="top", linespacing=1.35)
    arrow(ax, 0.675, ys[1] + 0.01, bw + 0.005, ys[1], color=RED, lw=2)
    ax.text(0.68, ys[3] + 0.04, "ATURAN BARU", fontsize=13, fontweight="bold", color=GREEN_TXT)
    ax.text(0.68, ys[3] - 0.02, "Baca baris ringkasan saja\n→ 219 mismatch → FAIL  ✓",
            fontsize=13, color=INK, va="top", linespacing=1.35)
    arrow(ax, 0.675, ys[3] + 0.01, bw + 0.005, ys[3], color=GREEN, lw=2)
    # bawah: aturan
    yb = 0.22
    box(ax, 0.0, yb - 0.17, 0.47, 0.20, RED_BG, "", ec=RED, lw=1.2)
    ax.text(0.015, yb, "Lama (src/agent_c_validator.py)", fontsize=13.5, fontweight="semibold", color=INK, va="top")
    ax.text(0.015, yb - 0.055, "• PASS kalau ada teks \"no mismatches\" di mana saja\n"
            "• Tidak ada tanda gagal sama sekali → PASS (default)", fontsize=12.5, color=INK2, va="top", linespacing=1.45)
    box(ax, 0.53, yb - 0.17, 0.47, 0.20, GREEN_BG, "", ec=GREEN, lw=1.2)
    ax.text(0.545, yb, "Baru (sama dengan tools/build_dataset.py)", fontsize=13.5, fontweight="semibold", color=INK, va="top")
    ax.text(0.545, yb - 0.055, "• PASS hanya jika \"Mismatches: 0 in N samples\"\n"
            "• Tidak ada baris ringkasan → FAIL (no-summary)", fontsize=12.5, color=INK2, va="top", linespacing=1.45)
    save(fig, "08_masalah3_log_prob058.png")


def fig_pass_palsu():
    rows, total, fp, new_fp, n_probs = load_audit()
    n = len(rows)
    old_fp = sum(fp.values())
    fig = new_fig("Masalah #3: berapa banyak PASS palsu?",
                  f"Semua {n} kode rusak disimulasikan ulang dan dinilai dengan aturan lama vs baru. "
                  "Semua terbukti rusak, jadi setiap PASS = PASS palsu.",
                  "Sumber: results/audit_validator.csv · scripts/audit_validator.py")
    ax = canvas(fig, (0.04, 0.12, 0.92, 0.70))
    L, x0, h = 0.80, 0.20, 0.17
    gap = 0.004
    for y, label, k in [(0.62, "Aturan lama", old_fp), (0.25, "Aturan baru", new_fp)]:
        ax.text(0.0, y + h / 2 + 0.025, label, fontsize=17, fontweight="semibold", color=INK, va="center")
        ax.text(0.0, y + h / 2 - 0.045, pct(100 * k / n), fontsize=15, color=RED if k else GREEN_TXT,
                va="center", fontweight="semibold")
        wk = L * k / n
        if k:
            box(ax, x0, y, wk - gap, h, RED, "", r=0.006)
            ax.text(x0 + 0.012, y + h / 2, f"{k} PASS palsu", fontsize=15, color="white",
                    va="center", fontweight="semibold")
        box(ax, x0 + (wk + gap if k else 0), y, L - wk - (gap if k else 0), h, GRAY, "", r=0.006)
        ax.text(x0 + (wk + gap if k else 0) + 0.015, y + h / 2, f"{n - k} dinilai FAIL (benar)",
                fontsize=15, color=INK, va="center")
        ax.text(x0 + L, y - 0.045, f"{n} kode rusak", fontsize=12, color=MUTED, ha="right")
    ax.text(0.0, 0.06, f"PASS palsu tersebar di {n_probs} soal, semuanya modul dengan lebih dari satu output "
            "(gerbang, FSM, jam digital).\nHampir sepertiga dataset tidak bisa dinilai dengan benar.",
            fontsize=13.5, color=INK2, linespacing=1.5)
    save(fig, "09_masalah3_pass_palsu_total.png")


def fig_pass_palsu_operator():
    rows, total, fp, _new, _ = load_audit()
    ops = sorted(total, key=lambda o: (fp[o], total[o]))
    fig = new_fig("Masalah #3: PASS palsu per jenis bug (aturan lama)",
                  "Batang merah = kode rusak yang lolos. Batang abu-abu = jumlah semua pasangan operator itu.",
                  "Sumber: results/audit_validator.csv · aturan baru: 0 PASS palsu di semua operator")
    ax = fig.add_axes((0.30, 0.12, 0.55, 0.70))
    ys = range(len(ops))
    xmax = max(total.values())
    for yy, o in zip(ys, ops):
        ax.barh(yy, total[o], height=0.56, color="#ecebe6")
        if fp[o]:
            ax.barh(yy, fp[o], height=0.56, color=RED)
        share = 100 * fp[o] / total[o]
        ax.text(total[o] + xmax * 0.015, yy,
                f"{fp[o]} dari {total[o]}  ({pct(share, 0)})" if fp[o] else f"0 dari {total[o]}",
                va="center", fontsize=12.5, color=INK if fp[o] else MUTED)
    ax.set_yticks(list(ys))
    ax.set_yticklabels(ops, fontsize=13, family=MONO)
    ax.set_xlim(0, xmax * 1.3)
    ax.set_xticks([0, 50, 100, 150])
    ax.set_xticklabels(["0", "50", "100", "150"], fontsize=11)
    ax.set_xlabel("jumlah pasangan bug", fontsize=12, color=MUTED)
    hgrid(ax)
    ax.spines["left"].set_color(AXIS)
    ax.spines["bottom"].set_visible(False)
    save(fig, "10_masalah3_pass_palsu_per_operator.png")


def fig_tests():
    fig = new_fig("Pengaman: jumlah test otomatis",
                  "python -m pytest tests -q   ·   sebelum perbaikan 24 test, sesudah 767 test lulus.",
                  "Sumber: pytest --collect-only per file · test_spec_no_leak memeriksa ke-737 pasangan satu per satu (+4 test perilaku)")
    ax = fig.add_axes((0.20, 0.30, 0.62, 0.44))
    cols = {"test_inject_operators.py": AQUA, "test_localizer.py": YELLOW,
            "test_spec_no_leak.py": BLUE, "test_validator_verdict.py": ORANGE}
    for yy, (lab, d) in zip([1, 0], [("Sebelum", TESTS_BEFORE), ("Sesudah", TESTS_AFTER)]):
        left = 0
        for f, c in cols.items():
            v = d.get(f, 0)
            if v:
                ax.barh(yy, v, left=left, height=0.5, color=c, edgecolor=SURF, linewidth=2)
                left += v
        ax.text(left + 12, yy, f"{left}", va="center", fontsize=20, fontweight="semibold", color=INK)
    ax.set_yticks([1, 0])
    ax.set_yticklabels(["Sebelum", "Sesudah"], fontsize=16, color=INK)
    ax.set_xlim(0, 860)
    ax.set_xticks([0, 200, 400, 600, 800])
    ax.set_xticklabels(["0", "200", "400", "600", "800"], fontsize=11)
    hgrid(ax)
    ax.spines["left"].set_color(AXIS)
    ax.spines["bottom"].set_visible(False)
    # legend
    for i, (f, c) in enumerate(cols.items()):
        v = TESTS_AFTER[f]
        new = f not in TESTS_BEFORE
        x = 0.20 + (i % 2) * 0.34
        y = 0.19 - (i // 2) * 0.06
        fig.add_artist(Rectangle((x, y - 0.012), 0.018, 0.024, color=c, transform=fig.transFigure))
        fig.text(x + 0.026, y, f"{f}  {v}" + ("  (baru)" if new else ""), fontsize=12.5,
                 color=INK if new else INK2, va="center", family=MONO)
    save(fig, "11_pengaman_jumlah_test.png")


def fig_kronologi():
    fig = new_fig("Bagaimana masalah #3 ditemukan",
                  "Perbaikan satu masalah membuka masalah lain. Inilah alasan verifikasi berlapis itu perlu.")
    ax = canvas(fig, (0.04, 0.08, 0.92, 0.77))
    steps = [
        ("Audit\ndokumen", "Temukan #1\n(spec bocor)\ndan #2\n(dev = data uji)", None),
        ("Perbaiki\n#1", "src/spec.py\n+ test baru\n(741 test)", None),
        ("Eksperimen\nkebocoran", "leak_ablation.py\nspec bocor\nvs spec asli", None),
        ("Anomali!", "3 pasangan:\n\"baseline\nalready passes\"\n= kode rusak\ndinilai lolos", RED),
        ("Temukan &\nperbaiki #3", "Agent C: PASS\nhanya jika\nMismatches: 0.\nAudit 737 kode\n→ 221 PASS palsu", RED),
        ("Jalankan\nulang #1", "pakai Agent C\nyang baru\n→ 10/10 vs\n10/10 PASS", GREEN),
    ]
    n = len(steps)
    xs = [0.02 + i * (0.96 / n) for i in range(n)]
    w = 0.96 / n - 0.02
    yline = 0.70
    ax.plot([xs[0] + 0.02, xs[-1] + w - 0.02], [yline, yline], color=AXIS, lw=2, transform=ax.transAxes, zorder=1)
    for i, (x, (head, body, col)) in enumerate(zip(xs, steps)):
        c = col or BLUE
        ax.plot(x + w / 2, yline, "o", ms=34, color=c, mec=SURF, mew=3, transform=ax.transAxes, zorder=2)
        ax.text(x + w / 2, yline, str(i + 1), ha="center", va="center", fontsize=16, color="white",
                fontweight="bold", transform=ax.transAxes, zorder=3)
        ax.text(x + w / 2, yline + 0.13, head, ha="center", va="center", fontsize=15,
                fontweight="semibold", color=INK, linespacing=1.2)
        bg = RED_BG if col == RED else GREEN_BG if col == GREEN else "#f3f2ee"
        box(ax, x, 0.20, w, 0.40, bg, "", r=0.012)
        ax.text(x + w / 2, 0.40, body, ha="center", va="center", fontsize=13, color=INK,
                linespacing=1.45, transform=ax.transAxes)
    ax.text(0.02, 0.08, "Yang tidak terdampak #3: dataset 737 pasangan tetap valid (build_dataset, gate1, oracle_check sejak awal "
            "memakai aturan benar),\ndan 3 hasil E2E Minggu 6 (Prob010, Prob012, Prob028) karena modulnya satu output.",
            fontsize=12, color=MUTED, va="center", linespacing=1.4)
    save(fig, "12_kronologi_penemuan.png")


if __name__ == "__main__":
    print("Menulis ke", OUT)
    fig_peta_masalah()
    fig_kebocoran_alur()
    fig_ablation()
    fig_split()
    fig_akurasi()
    fig_dev_vs_heldout()
    fig_per_operator_A()
    fig_log_prob058()
    fig_pass_palsu()
    fig_pass_palsu_operator()
    fig_tests()
    fig_kronologi()
