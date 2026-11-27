#!/usr/bin/env python3
"""Uso: adb exec-out cat ui.xml | uitap.py <regex> [print]  -> imprime 'x y' del centro del primer nodo cuyo text/content-desc case, o sale 1."""
import re, sys, xml.etree.ElementTree as ET
pat = re.compile(sys.argv[1])
root = ET.fromstring(sys.stdin.read())
for n in root.iter('node'):
    for a in ('text', 'content-desc'):
        v = n.get(a) or ''
        if v and pat.search(v):
            m = re.findall(r'\d+', n.get('bounds'))
            x1, y1, x2, y2 = map(int, m)
            if x2 > x1 and y2 > y1 and y1 < 2400:
                print((x1 + x2) // 2, (y1 + y2) // 2); sys.exit(0)
sys.exit(1)
