import re
s = "      4'ha: out = 1;"
m = re.search(r'^\s*[0-9]+\'.[a-fA-F0-9]', s)
if m: print('ok')
else: print('no')
