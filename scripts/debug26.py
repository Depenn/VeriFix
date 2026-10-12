import re
lines = ['      4\'ha: out = 1;']
for i, l in enumerate(lines, 1):
    if re.search(r"^\s*\d+'\w", l) and ':' in l and 'case' not in l and 'default' not in l:
        print('hit')
    if re.search(r'^\s*\d+\'.', l) and ':' in l and 'case' not in l and 'default' not in l:
        print('hit2')
    if re.search(r'^\s*(?:[0-9]+\')', l):
        print('hit3')
