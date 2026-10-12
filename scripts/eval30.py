import json, pathlib, subprocess, sys, csv, random
root = pathlib.Path(r"D:/My/_Academic/College/VERIFIX/VeriFix")
js = sorted((root/"data/injected").glob("*.json"))
random.seed(42)
jsl = list(js)
random.shuffle(jsl)
samples = jsl[:30]
reslist = []
for n in samples:
    try:
        r = json.loads(n.read_text())
    except:
        continue
    bugL = r["bug_line"]; op = r["operator"]; prob = r["problem"]
    p = root/"work"/(n.name.replace(".json",".v"))
    p.write_text(r["buggy"], encoding="utf-8")
    try:
        out = subprocess.run([sys.executable, str(root/"src"/"agent_a_localizer.py"), "--file", str(p)], capture_output=True, text=True, timeout=5)
        stdout = out.stdout
    except Exception:
        stdout = ""
    found=False; rank=999
    for i,x in enumerate(stdout.splitlines(),1):
        x=x.strip()
        if x.startswith("L"):
            try:
                ln=int(x[1:].split(":")[0])
                if ln==bugL:
                    found=True; rank=min(rank,i)
            except: pass
    reslist.append((n.name, prob, op, bugL, found, rank))
tp1 = sum(1 for *_,f,rk in reslist if f and rk==1)
tp3 = sum(1 for *_,f,rk in reslist if f and rk<=3)
foundn = sum(1 for *_,f,_ in reslist if f)
mrr=0.0
for *_,f,rk in reslist:
    if f: mrr += 1.0/rk
if foundn: mrr/=foundn
csvp = root/"work"/"localizer_eval.csv"
with open(csvp,"w",newline="",encoding="utf-8") as f:
    w=csv.writer(f)
    w.writerow(["file","problem","operator","bug_line","found","rank"])
    for row in reslist: w.writerow(row)
sump = root/"work"/"localizer_eval_summary.txt"
sump.write_text(f"N={len(reslist)} found={foundn} top1={tp1} top3={tp3} mrr={mrr:.3f}\n")
print(f"N={len(reslist)} found={foundn} top1={tp1} top3={tp3} mrr={mrr:.3f}")
