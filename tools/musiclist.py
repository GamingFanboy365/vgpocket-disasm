#!/usr/bin/env python3
"""List the tracks of the NSF files makensf.py builds, by running each game's sound driver.

usage: musiclist.py [MODULE ...] [--frames N] [--wiki]
For each track: NSF track number, request number and sound number, whether the game's code
requests it, its length in frames, and the channels it uses. The tracks are run the way the
NSF plays them (the INIT stub, then the driver's frame routine once per frame) in a small
6502 interpreter, for at most N frames (default 9000, 2.5 minutes).

Length: "ends N" when all six driver channels have stopped (the stream command $FF ended
them) after N frames; "loops N" when every channel that is still playing has run the stream
command $FE $FF (jump) at least once, N being the frame of the last such first jump (so a
song plays once through in N frames and then repeats from its loop points); "repeats N"
when the driver's whole RAM block at frame N equals an earlier frame's (a loop made without
that command); "> N" when none of these happened within the frame limit.

Requested: "yes" when the game's code stores the request number as a constant to the
driver's request byte (LDA #n / STA request, or LDA #n / JSR to a routine that starts with
STA request); "computed" when the game computes it and the code was read by hand (COMPUTED
below, printed under the game); "-" otherwise. Other stores of a variable or table value to
the request byte are listed under each game by file offset.

Channels: the driver's six channels (0 square 1, 1 square 2, 2 triangle, 3 noise, 4 square 1
for effects, 5 noise for effects) the sound's header starts, and "DMC" if the run started
a sample. --wiki prints the summary table used in wiki/Sound_driver.wiki.
"""
import os, sys, argparse
HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import vgpocket as vg
import makensf
import m6502

CHANNEL = ['sq1', 'sq2', 'tri', 'noise', 'sq1 fx', 'noise fx']

class Stop(Exception): pass

class NSFCPU:
    """6502 (official opcodes) with the NSF's memory map: 2 KB RAM mirrored to $1FFF, APU
    registers logged, $8000-$FFFF from the NSF's banks. No timing; one PLAY call per frame."""
    def __init__(self, nsf):
        self.mem = bytearray(0x10000)
        load = nsf[8] | nsf[9] << 8
        data = bytes(load & 0xFFF) + nsf[0x80:]
        banks = nsf[0x70:0x78]
        for k in range(8):
            p = data[banks[k] * 0x1000:banks[k] * 0x1000 + 0x1000]
            self.mem[0x8000 + k * 0x1000:0x8000 + k * 0x1000 + len(p)] = p
        self.init = nsf[10] | nsf[11] << 8; self.play = nsf[12] | nsf[13] << 8
        self.a = self.x = self.y = 0; self.sp = 0xFD; self.p = 0x24
        self.apu = []                     # (register, value) writes of the current call
        self.hooks = {}
        self.romwrites = 0

    def rd(self, a):
        if a < 0x2000: return self.mem[a & 0x7FF]
        return self.mem[a]

    def wr(self, a, v):
        if a < 0x2000: self.mem[a & 0x7FF] = v
        elif 0x4000 <= a <= 0x4017: self.apu.append((a, v))
        elif a >= 0x8000: self.romwrites += 1

    def call(self, addr, a=0, x=0, maxsteps=200000):
        self.a, self.x = a, x
        mem = self.mem; rd = self.rd; wr = self.wr; hooks = self.hooks
        sp = 0xFD
        mem[0x1FD] = 0xFF; mem[0x1FC] = 0xFE; sp = 0xFB    # return address $FFFF
        pc = addr; A = self.a; X = self.x; Y = self.y; P = self.p
        OPS = m6502.OPS; SIZE = m6502.SIZE
        n = 0
        while pc != 0xFFFF:
            n += 1
            if n > maxsteps: raise Stop('no return from $%04X' % addr)
            if pc in hooks: hooks[pc](self, X)
            op = mem[pc] if pc >= 0x8000 else rd(pc)
            d = OPS.get(op)
            if d is None: raise Stop('opcode $%02X at $%04X' % (op, pc))
            mn, mode = d
            size = SIZE[mode]
            if size > 1:
                b1 = rd((pc + 1) & 0xFFFF)
                if size == 3: w = b1 | rd((pc + 2) & 0xFFFF) << 8
            npc = (pc + size) & 0xFFFF
            if mode == 'imm' or mode == 'imp' or mode == 'acc' or mode == 'rel': ea = None
            elif mode == 'zp': ea = b1
            elif mode == 'abs': ea = w
            elif mode == 'abx': ea = (w + X) & 0xFFFF
            elif mode == 'aby': ea = (w + Y) & 0xFFFF
            elif mode == 'izy': ea = ((mem[b1] | mem[(b1 + 1) & 0xFF] << 8) + Y) & 0xFFFF
            elif mode == 'zpx': ea = (b1 + X) & 0xFF
            elif mode == 'zpy': ea = (b1 + Y) & 0xFF
            elif mode == 'izx':
                z = (b1 + X) & 0xFF; ea = mem[z] | mem[(z + 1) & 0xFF] << 8
            else: ea = w
            c = P & 1
            if mn == 'LDA':
                A = b1 if mode == 'imm' else rd(ea); P = (P & 0x7D) | (A & 0x80) | (0 if A else 2)
            elif mn == 'STA': wr(ea, A)
            elif mn == 'LDX':
                X = b1 if mode == 'imm' else rd(ea); P = (P & 0x7D) | (X & 0x80) | (0 if X else 2)
            elif mn == 'LDY':
                Y = b1 if mode == 'imm' else rd(ea); P = (P & 0x7D) | (Y & 0x80) | (0 if Y else 2)
            elif mode == 'rel':
                t = {'BPL': not P & 0x80, 'BMI': P & 0x80, 'BVC': not P & 0x40, 'BVS': P & 0x40,
                     'BCC': not c, 'BCS': c, 'BNE': not P & 2, 'BEQ': P & 2}[mn]
                if t: npc = (npc + (b1 - 256 if b1 >= 128 else b1)) & 0xFFFF
            elif mn in ('CMP', 'CPX', 'CPY'):
                r = A if mn == 'CMP' else X if mn == 'CPX' else Y
                v = b1 if mode == 'imm' else rd(ea); t = (r - v) & 0xFF
                P = (P & 0x7C) | (1 if r >= v else 0) | (t & 0x80) | (0 if t else 2)
            elif mn == 'STX': wr(ea, X)
            elif mn == 'STY': wr(ea, Y)
            elif mn in ('INX', 'INY', 'DEX', 'DEY'):
                if mn == 'INX': X = (X + 1) & 0xFF; t = X
                elif mn == 'INY': Y = (Y + 1) & 0xFF; t = Y
                elif mn == 'DEX': X = (X - 1) & 0xFF; t = X
                else: Y = (Y - 1) & 0xFF; t = Y
                P = (P & 0x7D) | (t & 0x80) | (0 if t else 2)
            elif mn in ('TAX', 'TAY', 'TXA', 'TYA', 'TSX', 'TXS'):
                if mn == 'TAX': X = t = A
                elif mn == 'TAY': Y = t = A
                elif mn == 'TXA': A = t = X
                elif mn == 'TYA': A = t = Y
                elif mn == 'TSX': X = t = sp
                else: sp = X; t = None
                if t is not None: P = (P & 0x7D) | (t & 0x80) | (0 if t else 2)
            elif mn == 'JSR':
                r = (pc + 2) & 0xFFFF
                mem[0x100 + sp] = r >> 8; sp = (sp - 1) & 0xFF
                mem[0x100 + sp] = r & 0xFF; sp = (sp - 1) & 0xFF
                npc = w
            elif mn == 'RTS':
                sp = (sp + 1) & 0xFF; lo = mem[0x100 + sp]; sp = (sp + 1) & 0xFF
                npc = ((lo | mem[0x100 + sp] << 8) + 1) & 0xFFFF
            elif mn == 'JMP':
                if mode == 'abs': npc = w
                else: npc = rd(w) | rd((w & 0xFF00) | ((w + 1) & 0xFF)) << 8
            elif mn in ('AND', 'ORA', 'EOR'):
                v = b1 if mode == 'imm' else rd(ea)
                A = A & v if mn == 'AND' else A | v if mn == 'ORA' else A ^ v
                P = (P & 0x7D) | (A & 0x80) | (0 if A else 2)
            elif mn in ('ADC', 'SBC'):
                v = b1 if mode == 'imm' else rd(ea)
                if mn == 'SBC': v ^= 0xFF
                r = A + v + c
                ov = 0x40 if (~(A ^ v) & (A ^ r) & 0x80) else 0
                A = r & 0xFF
                P = (P & 0x3C) | (1 if r > 0xFF else 0) | ov | (A & 0x80) | (0 if A else 2)
            elif mn in ('ASL', 'LSR', 'ROL', 'ROR'):
                v = A if mode == 'acc' else rd(ea)
                if mn == 'ASL': r = (v << 1) & 0xFF; nc = v >> 7
                elif mn == 'LSR': r = v >> 1; nc = v & 1
                elif mn == 'ROL': r = ((v << 1) | c) & 0xFF; nc = v >> 7
                else: r = (v >> 1) | (c << 7); nc = v & 1
                P = (P & 0x7C) | nc | (r & 0x80) | (0 if r else 2)
                if mode == 'acc': A = r
                else: wr(ea, r)
            elif mn in ('INC', 'DEC'):
                r = (rd(ea) + (1 if mn == 'INC' else -1)) & 0xFF
                P = (P & 0x7D) | (r & 0x80) | (0 if r else 2); wr(ea, r)
            elif mn == 'BIT':
                v = rd(ea); P = (P & 0x3D) | (v & 0xC0) | (0 if A & v else 2)
            elif mn == 'PHA': mem[0x100 + sp] = A; sp = (sp - 1) & 0xFF
            elif mn == 'PLA':
                sp = (sp + 1) & 0xFF; A = mem[0x100 + sp]; P = (P & 0x7D) | (A & 0x80) | (0 if A else 2)
            elif mn == 'PHP': mem[0x100 + sp] = P | 0x30; sp = (sp - 1) & 0xFF
            elif mn == 'PLP': sp = (sp + 1) & 0xFF; P = mem[0x100 + sp] & 0xEF | 0x20
            elif mn == 'CLC': P &= 0xFE
            elif mn == 'SEC': P |= 1
            elif mn == 'CLI': P &= 0xFB
            elif mn == 'SEI': P |= 4
            elif mn == 'CLV': P &= 0xBF
            elif mn == 'CLD': P &= 0xF7
            elif mn == 'SED': P |= 8
            elif mn == 'NOP': pass
            else: raise Stop('%s at $%04X' % (mn, pc))
            pc = npc
        self.a, self.x, self.y, self.p = A, X, Y, P

def request_sites(d):
    """({request: [file offsets]}, [file offsets]): the game's constant stores to the request byte
    (LDA/LDX/LDY #n directly before the store, or LDA #n before a JSR to a routine that starts
    with STA request), and the stores and calls that pass a value from elsewhere"""
    rom = vg.rom(); m = d.m
    lo, hi = d.request & 0xFF, d.request >> 8
    drv = (d.bank * 0x2000 + (d.entry & 0x1FFF), d.bank * 0x2000 + (d.playreq & 0x1FFF) + 10)
    stores = []; calls = {}
    for b in m['banks']:
        s = b * 0x2000
        for k in range(s + 2, s + 0x2000 - 2):
            op = rom[k]
            if op in (0x8D, 0x8E, 0x8C) and rom[k + 1] == lo and rom[k + 2] == hi and not drv[0] <= k < drv[1]:
                stores.append(k)
            elif op == 0x20 and rom[k + 2] >= 0x80:
                calls.setdefault((rom[k + 1] | rom[k + 2] << 8) & 0x1FFF, []).append(k)
    const = {}; other = []
    load = {0x8D: 0xA9, 0x8E: 0xA2, 0x8C: 0xA0}
    for k in stores:
        if rom[k - 2] == load[rom[k]]:
            const.setdefault(rom[k - 1], []).append(k); continue
        if rom[k] == 0x8D and (k & 0x1FFF) in calls:          # a routine that starts with STA request
            for c in calls[k & 0x1FFF]:
                if rom[c - 2] == 0xA9: const.setdefault(rom[c - 1], []).append(c)
                else: other.append(c)
            continue
        if rom[k - 1] == 0x60 and rom[k + 3] in (0x60, 0x20):   # a routine (after an RTS) that nothing calls
            continue
        other.append(k)
    return const, sorted(other)

# Requests the game computes, read from its code by hand
COMPUTED = {
    'engine10': ({0, 1, 2, 3, 4, 5, 6, 7, 8, 9},
                 'PlaySubGameMusic ($C34E, bank $1E) requests the sub-game number ($90 & $0F); it is called '
                 'by Bandit Racer (0), Motor Rally (1), River Racing (2), Butterfly Catch (5), Pipelines (6), '
                 'Bird Droppings (7), Go Ball (8) and Spin Ball (9). Air War (3) and Aero Engine (4) do not '
                 'call it; in recorded runs of the two games the music is that of requests $03 and $04.'),
    'g09_earth_sstarfighter': ({2, 3, 4, 5},
                 'PlayRoundMusic ($EDBE) requests round $0601 + 2; the game has four rounds (0-3).'),
    'g22_smash_ball': ({0, 1, 2, 3},
                 'The match start ($C235) and a button handler ($C35A) request round $061C - 1; InitGame '
                 'sets the round to 1 and $C582 adds 1 after a won match (four rounds lead up the '
                 '16-player knock-out bracket).'),
}

def run_track(nsf, d, track, frames):
    cpu = NSFCPU(nsf)
    jumps = {}
    cur = [0]
    def onjump(c, x):
        jumps.setdefault(x, cur[0])
    if d.loop_pc: cpu.hooks[d.loop_pc] = onjump
    cpu.call(cpu.init, track, 0)
    chans = set()
    dmc = any(r == 0x4015 and v & 0x10 for r, v in cpu.apu)
    ch = d.channels & 0x7FF
    ram = d.ram & 0x7FF
    seen = {}
    for f in range(frames):
        cur[0] = f
        cpu.apu = []
        cpu.call(cpu.play)
        for r, v in cpu.apu:
            if r == 0x4015 and v & 0x10: dmc = True
        active = [k for k in range(6) if cpu.mem[ch + k]]
        chans.update(active)
        res = dict(chans=chans, dmc=dmc, err=cpu.romwrites)
        if not active:
            return dict(kind='ends', frames=f + 1, **res)
        if all(k in jumps for k in active):
            return dict(kind='loops', frames=max(jumps[k] for k in active), **res)
        state = bytes(cpu.mem[ram:ram + 0xE0])        # the driver's whole state: a repeat is a loop
        if state in seen:
            return dict(kind='repeats', frames=f, period=f - seen[state], **res)
        seen[state] = f
    return dict(kind='>', frames=frames, **res)

def listing(name, frames):
    nsf, d, tracks = makensf.build(name)
    const, other = request_sites(d)
    m = d.m
    rows = []
    first = {}
    for t, (r, s) in enumerate(tracks):
        hdr = d.header(s)
        key = d.word(d.ptab + 2 * s) if s < 0x37 else ('dmc', s)
        same = first.setdefault(key, t)
        try:
            res = run_track(nsf, d, t, frames)
        except Stop as e:
            res = dict(kind='error', frames=0, chans=set(), dmc=False, err=str(e))
        comp = COMPUTED.get(name, (set(), ''))[0]
        rows.append(dict(track=t + 1, request=r, sound=s, requested='yes' if r in const else 'computed' if r in comp else '-', same=same + 1 if same != t else None,
                         header=[c for c, a in hdr] if hdr else [], **res))
    return d, rows, const, other

def fmt_len(r):
    if r['kind'] == 'error': return 'error'
    sec = r['frames'] / 60.0988
    return '%s %d (%d:%02d)' % (r['kind'], r['frames'], int(sec) // 60, int(sec) % 60)

def wiki_row(d, rows):
    """one row of the table in wiki/Sound_driver.wiki"""
    m = d.m
    if m['name'] == 'engine10': game = '[[Shared engine]]'
    elif m['name'] == 'menu': game = '[[Boot menu]]'
    else:
        t = m['title']; link = t.replace("'", '')
        game = '[[%s]]' % t if link == t else '[[%s|%s]]' % (link, t)
    def group(rs):
        distinct = len(set(d.word(d.ptab + 2 * r['sound']) for r in rs))
        used = [r for r in rs if r['requested'] != '-']
        unused = ', '.join('$%02X' % r['request'] for r in rs if r['requested'] == '-')
        n = '%d' % len(rs) + (' (%d different)' % distinct if distinct != len(rs) else '')
        return n, '%d' % len(used), unused or 'none'
    mus = [r for r in rows if r['sound'] >= 0x28]
    fx = [r for r in rows if r['sound'] < 0x28]
    a, b = group(mus), group(fx)
    return '|-\n| %s || $%03X || $%04X || $%04X || %s || %s || %s || %s || %s || %s' % (
        game, d.bank, d.entry, d.request, a[0], a[1], a[2], b[0], b[1], b[2])

def main():
    ap = argparse.ArgumentParser(description=__doc__.split('\n')[0])
    ap.add_argument('modules', nargs='*')
    ap.add_argument('--frames', type=int, default=9000)
    ap.add_argument('--wiki', action='store_true')
    a = ap.parse_args()
    names = a.modules or [m['name'] for m in makensf.modules()]
    for n in names:
        d, rows, const, other = listing(n, a.frames)
        m = d.m
        if a.wiki:
            print(wiki_row(d, rows))
            continue
        print('%s: %s, driver in bank $%03X at $%04X, %d tracks' % (n, m['title'], d.bank, d.entry, len(rows)))
        print('  track request sound requested length              channels')
        for r in rows:
            ch = ', '.join(CHANNEL[c] for c in sorted(r['chans'] | set(r['header'])))
            if r['dmc']: ch += (', ' if ch else '') + 'DMC'
            note = ' (same sound as track %d)' % r['same'] if r['same'] else ''
            if r['kind'] == 'error': note += ' ' + r['err']
            print('  %5d   $%02X   $%02X   %-9s %-18s %s%s' % (r['track'], r['request'], r['sound'],
                  r['requested'], fmt_len(r), ch, note))
        unk = sorted(set(const) - set(r['request'] for r in rows) - {0xFE, 0xFF})
        if unk:
            print('  requested by the game but not startable: %s' % ', '.join('$%02X' % x for x in unk))
        if other:
            print('  requests stored from a variable or table at file %s' % ', '.join('$%06X' % k for k in other))
        if n in COMPUTED:
            print('  ' + COMPUTED[n][1])

if __name__ == '__main__':
    main()
