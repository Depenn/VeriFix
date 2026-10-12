from tools.parse_vcd import VCDParser
from pathlib import Path
import sys
vp = VCDParser().parse(Path(sys.argv[1]) if len(sys.argv)>1 else Path('work/_t4/wave.vcd'))
mm = None
for k,n in vp.vars.items():
    if 'mismatch' in n:
        mm=k; break
if mm is None:
    print('none')
else:
    seen0=False
    for t,vid,v in vp.changes:
        if vid==mm:
            vl=str(v).lower()
            if vl=='0': seen0=True
            if vl=='1' and seen0:
                print(t); sys.exit(0)
    print('no')
