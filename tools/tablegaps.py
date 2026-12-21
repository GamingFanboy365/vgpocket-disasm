#!/usr/bin/env python3
"""Find unread bytes inside data tables and list them in data/regions/zz_table_gaps.txt.

A run of unidentified bytes counts as part of a table when
  * the byte just before it and the byte just after it were both read as data
    (not executed) in the emulator recordings (data/vgpocket.cdl.gz),
  * both ends are in the same 8 KB bank, and
  * no label of the generated source lies inside the run or on the byte after
    it: nothing refers to an address there, so the run and the bytes read on
    both sides of it are one data object (the entries of a table that the
    recorded play did not happen to read, or the unread fields of records).

usage: tablegaps.py          rewrite data/regions/zz_table_gaps.txt
"""
import os, sys, gzip, tempfile
ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(ROOT, 'tools'))
import progress, disasm

OUT = 'zz_table_gaps.txt'

def main():
    progress.SKIP_REGION_FILES.add(OUT)
    known, _ = progress.rom_measure(want_map=True)
    ctx = disasm.prepare()
    labels = {}
    with tempfile.TemporaryDirectory() as tmp:
        for m in ctx['mods']:
            r = disasm.emit(ctx, m, os.path.join(tmp, m['name']))
            for f, nm in r['labels'].items(): labels[f] = (nm, m['name'])
    rom = ctx['R'].rom
    n = len(rom)
    fl = gzip.open(os.path.join(ROOT, 'data', 'vgpocket.cdl.gz')).read()[:n]
    dummy = progress.last_dummy     # dummy reads prove nothing (tools/dummyreads.py)
    isdata = lambda k: 0 <= k < n and fl[k] & 4 and not fl[k] & 3 and k not in dummy
    lines = ['; unread bytes inside data tables: written by tools/tablegaps.py (see its docstring); do not edit',
             '; START END gap ; table label before the gap']
    total = 0
    i = 0
    while i < n:
        if known[i]: i += 1; continue
        j = i
        while j < n and not known[j] and j // 0x2000 == i // 0x2000: j += 1
        a, b = i, j
        i = j
        if a // 0x2000 != b // 0x2000 or (a - 1) // 0x2000 != a // 0x2000: continue
        if not (isdata(a - 1) and isdata(b)): continue
        if any(k in labels for k in range(a, b + 1)): continue
        k = a - 1
        while k >= (a // 0x2000) * 0x2000 and k not in labels: k -= 1
        owner = labels.get(k)
        note = ('inside %s (%s), read before and after' % owner) if owner else 'read before and after, no label before it in the bank'
        lines.append('%06X %06X gap ; %s' % (a, b, note))
        total += b - a
    open(os.path.join(ROOT, 'data', 'regions', OUT), 'w').write('\n'.join(lines) + '\n')
    print('%d runs, %d bytes' % (len(lines) - 2, total))

if __name__ == '__main__':
    main()
