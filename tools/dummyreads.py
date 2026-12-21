#!/usr/bin/env python3
"""ROM bytes that the recording log marks as read only because of a 6502 dummy read.

The 6502 makes bus reads whose value it throws away, and the emulator's
code/data log (flag 4, "CPU read") cannot tell them from real reads:

  A  after the opcode of RTS or RTI the CPU reads the next byte;
  B  a taken branch that crosses a page first reads the old page with the new
     low byte, (PC after the branch AND $FF00) OR (target AND $FF).

  C  a taken branch also reads the opcode after it (the instruction it skips).

A byte whose only flag is 4, that is not decoded as code, and that is the dummy
address of an executed RTS/RTI or branch is therefore not proven to be read. tools/progress.py does not count such a byte as identified from the
flag alone, and tools/tablegaps.py does not take it as the edge of a table. It
still counts when something else identifies it (a region note, a copy, a table
gap between two real reads).

Not covered: the dummy read of an indexed instruction that crosses a page
(effective address - $100). Its address depends on the index register, so it
cannot be told from the code alone.

usage: dummyreads.py        list the bytes
"""
import os, sys
ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(ROOT, 'tools'))

BRANCH = {0x10, 0x30, 0x50, 0x70, 0x90, 0xB0, 0xD0, 0xF0}

def static_dummy(rom, flags, cmap, origins):
    """{file offset of the dummy-read byte: (kind 'A', 'B' or 'C', file offset of the instruction)}"""
    out = {}
    for off in cmap:
        if not flags[off] & 1: continue
        bank = off >> 13
        org = origins[bank]
        if org is None: continue
        op = rom[off]
        if op in (0x60, 0x40):
            d = off + 1
            if d >> 13 == bank and flags[d] == 4 and d not in cmap: out.setdefault(d, ('A', off))
        elif op in BRANCH:
            pc = org + (off & 0x1FFF) + 2
            o = rom[off + 1]
            t = pc + (o - 256 if o > 127 else o)
            if (t ^ pc) & 0xFF00:
                rel = ((pc & 0xFF00) | (t & 0xFF)) - org
                if 0 <= rel < 0x2000:
                    d = bank * 0x2000 + rel
                    if flags[d] == 4 and d not in cmap: out.setdefault(d, ('B', off))
            d = off + 2
            if d >> 13 == bank and flags[d] == 4 and d not in cmap: out.setdefault(d, ('C', off))
    return out

def main():
    import progress
    progress.rom_measure()
    c = progress.last_ctx
    d = progress.last_dummy
    known, _ = progress.rom_measure(want_map=True)
    for k in sorted(d):
        kind, src = d[k]
        bank = k >> 13
        org = c['origins'][bank]
        print('%06X %s bank %03X $%04X  %s at $%04X  %s' % (
            k, c['owner'][bank]['name'], bank, org + (k & 0x1FFF),
            {'A': 'RTS/RTI', 'B': 'branch (wrong page)', 'C': 'branch (next opcode)'}[kind], org + (src & 0x1FFF),
            'identified otherwise' if known[k] else 'unknown'))
    print('%d bytes, %d still unknown' % (len(d), sum(1 for k in d if not known[k])))

if __name__ == '__main__':
    main()
