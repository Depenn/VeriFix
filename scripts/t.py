import re
s = "      4'ha: out = 1;"
m = re.search(r"^\s*\d+'\w", s)
print('ok' if m else 'no')
s2 = "      4'h8: out = 1;"
m = re.search(r"^\s*\d+'\w", s2)
print('ok' if m else 'no')
