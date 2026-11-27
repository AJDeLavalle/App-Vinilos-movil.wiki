#!/usr/bin/env python3
"""stdin: líneas de `ax list`; imprime N centros 'x<TAB>y<TAB>etiqueta' repartidos (primero, último y los intermedios)."""
import re, sys
N = int(sys.argv[1]); items = []
for ln in sys.stdin:
    m = re.search(r'\| text=(.*?) \| desc=(.*?) \| clickable=(\w+) \| b=\[(\d+),(\d+)\]\[(\d+),(\d+)\]', ln)
    if not m: continue
    t, d, c, x1, y1, x2, y2 = m.groups()
    lab = (t if t != 'null' else '') or (d if d != 'null' else '') or ('(sin texto) ' + ln.split('::')[1].split('|')[0].strip())
    items.append(((int(x1)+int(x2))//2, (int(y1)+int(y2))//2, lab))
if len(items) > N:
    idx = sorted(set(round(i*(len(items)-1)/(N-1)) for i in range(N))); items = [items[i] for i in idx]
for x, y, l in items: print(f"{x}\t{y}\t{l}")
