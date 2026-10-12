from tools.parse_vcd import VCDParser
from pathlib import Path
vp = VCDParser().parse(Path('work/_t4/wave.vcd'))
mm = None
for k,n in vp.vars.items():
    if 'mismatch' in n:
        mm = k
        break
if mm is None:
    print('x')
else:
    for t,vid,v in vp.changes:
        if vid == mm and str(v).lower() == '1':
            print(t)
            break
    else:
        print('no')
