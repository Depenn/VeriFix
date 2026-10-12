import json, pathlib, subprocess, sys, csv

root = pathlib.Path(r"D:/My/_Academic/College/VERIFIX/VeriFix")

samples = [
  "Prob071_always_casez__width_truncate__L10.json",
  "Prob098_circuit7__posedge_to_negedge__L8.json",
  "Prob087_gates__op_swap__L16.json",
  "Prob033_ece241_2014_q1c__cmp_flip__L11.json",
  "Prob033_ece241_2014_q1c__logic_invert__L11.json",
  "Prob124_rule110__op_swap__L14.json",
  "Prob104_mt2015_muxdff__initial_value__L10.json",
  "Prob115_shift18__width_truncate__L17.json",
  "Prob066_edgecapture__nonblocking_to_blocking__L12.json",
  "Prob106_always_nolatches__sens_drop__L10.json",
  "Prob054_edgedetect__nonblocking_to_blocking__L11.json",
  "Prob116_m2014_q3__case_value__L16.json",
  "Prob011_norgate__paren_drop__L8.json",
  "Prob111_fsm2s__cmp_flip__L26.json",
  "Prob013_m2014_q4e__paren_drop__L8.json",
  "Prob056_ece241_2013_q7__posedge_to_negedge__L9.json",
  "Prob052_gates100__logic_invert__L10.json",
  "Prob106_always_nolatches__case_value__L13.json",
  "Prob053_m2014_q4d__initial_value__L9.json",
  "Prob097_mux9to1v__sens_drop__L16.json",
]

reslist = []
for n in samples:
    j = root / "data/injected" / n
    if not j.exists(): 
        continue
    r = json.loads(j.read_text())
    bugL = r["bug_line"]
    p = root / "work" / (n.replace(".json", ".v"))
    p.write_text(r["buggy"], encoding="utf-8")
    try:
        out = subprocess.run([sys.executable, str(root / "src" / "agent_a_localizer.py"), "--file", str(p)], capture_output=True, text=True, timeout=5)
        stdout = out.stdout
    except Exception as e:
        stdout = ""
    found = False; rank = 999
    for i, x in enumerate(stdout.splitlines(), 1):
        x = x.strip()
        if not x.startswith("L"): continue
        try:
            ln = int(x[1:].split(":")[0])
            if ln == bugL:
                found = True; rank = min(rank, i)
        except: pass
    reslist.append((n, bugL, found, rank))

# summary
tp1 = sum(1 for _,_,f,rk in reslist if f and rk==1)
tp3 = sum(1 for _,_,f,rk in reslist if f and rk<=3)
foundn = sum(1 for _,_,f,_ in reslist if f)
mrr = 0.0
for _,_,f,rk in reslist:
    if f: mrr += 1.0/rk
if foundn: mrr /= foundn

# write csv
csvp = root / "work" / "localizer_eval_sample.csv"
with open(csvp, "w", newline="", encoding="utf-8") as f:
    w = csv.writer(f)
    w.writerow(["problem_operator", "bug_line", "found", "rank"])
    for n, bugL, found, rank in reslist:
        w.writerow([n, bugL, found, rank])
sump = root / "work" / "localizer_eval_sample_summary.txt"
sump.write_text(f"N={len(reslist)} found={foundn} top1={tp1} top3={tp3} mrr={mrr:.3f}\n", encoding="utf-8")
print(f"N={len(reslist)} found={foundn} top1={tp1} top3={tp3} mrr={mrr:.3f}")
