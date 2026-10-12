import csv, pathlib
root = pathlib.Path(r"D:/My/_Academic/College/VERIFIX/VeriFix")
csvp = root/"work"/"localizer_eval.csv"
with open(csvp) as f:
    rows = list(csv.DictReader(f))
miss = [x for x in rows if x['found']=='False']
for m in miss[:10]:
    print(m['file'], m['operator'], m['bug_line'])
