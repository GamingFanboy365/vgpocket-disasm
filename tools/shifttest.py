#!/usr/bin/env python3
"""Shift test: can code and data inside a bank move, with every reference following it?

usage: shifttest.py [BANK ...] [--module NAME ...] [--all] [-n N] [--at CPU]
                    [--jobs J] [--work DIR] [--verbose] [--list]
                    [--numeric] [--run GAME [--frames F] [--seed S] [--furb FURB_CLI]]

For each bank tested, the module's source is generated again (tools/disasm.py,
into WORK/<module>/) with N filler bytes (`.res N, $EA`) inserted at the
insertion point, and N bytes taken out of the bank's padding further on, so the
bank keeps its 8 KB.  The module is assembled and linked on its own, and the
result is checked against the original ROM:

  static check   Every byte of the module must equal the original byte at its
                 old position (for the shifted bank: the same offset before the
                 insertion point, offset - N between the insertion point and the
                 cut, the same offset after the cut), except the bytes of
                 symbolic references into the shifted bank, which must hold the
                 old address + N exactly when the old address lies in the moved
                 range, and branch offsets across the insertion point.
                 Which bytes are symbolic references is found by linking the
                 unshifted module a second and third time with the bank placed
                 $0001 and $0100 bytes away from its address: every byte that
                 changes is the low or the high byte of an address the source
                 expresses with a label in that bank.
  numeric refs   Every address field the disassembly knows of (absolute operands
                 of decoded instructions, jump-table words, pointer tables,
                 immediate pairs that build a pointer, the vectors) that holds a
                 numeric address inside the moved range.  References from the
                 shifted bank itself, and from banks for which the target bank is
                 the only one of the module mapped at that address, are failures;
                 references from banks that see several of the module's banks at
                 that address (usually the fixed bank calling into a switchable
                 bank) cannot be resolved statically and are listed as ambiguous.

A bank passes when the build succeeds, no byte differs unexplained and no
failing numeric reference is left.

Insertion point (unless --at CPU): the first label after the bank start that
starts a routine (an instruction after RTS/RTI/JMP or after data), else the first
code label, else the first label; a label with a branch across it that the N
bytes would put out of range is passed over.  Banks with no label after their start (graphics
and other data no code reads by address) are skipped: nothing in them is
addressed, so inserting would only show that nothing is known about them.
Padding: the last run of at least max(N, 32) equal bytes ($00 or $FF) after
the insertion point that the code/data log never saw accessed (bytes it saw end a run), holds no code and
no label in its last N bytes; the last N bytes of that run are removed.
Banks without such a run are skipped.

--run GAME (launch-table index, 0-49, or 'auto' for the module's game; the boot
menu is game 0's launch) also makes a dynamic test: the shifted bank is put
into a copy of the ROM, and the original and the shifted ROM are run in furb_cli
with the same scripted input (the menu launch and random play of
tools/playgame.py, --seed S, --frames F); the frame hashes (--hashes) must
match.  Use -n 256 for it: moving code by a multiple of 256 bytes keeps every
page crossing, so the cycle timing stays the same.  With other amounts a frame
or two can differ where a routine became a few cycles slower (the hashes agree
again afterwards); a reference the shift breaks makes the game go wrong for good.

--list prints the insertion point and padding chosen for each bank and stops.
--numeric generates the source as disasm.py did before it wrote references with
labels (the same fields are still reported), to compare.
"""
import os, sys, argparse, subprocess, collections, random, re, shutil
HERE = os.path.dirname(os.path.abspath(__file__)); ROOT = os.path.normpath(os.path.join(HERE, '..'))
sys.path.insert(0, HERE)
import disasm, m6502, vgpocket as vg

BANK = disasm.BANK
FURB = os.environ.get('FURB_CLI', 'furb_cli')     # the emulator (tools/furb_cdl_patch.py builds one)

def cfg_text(banks, origins, moved=None):
    """ld65 configuration for one module's banks, written one after the other;
    moved = (bank, delta) links that bank at origin + delta"""
    L = ['MEMORY {']
    for b in banks:
        st = origins[b] + (moved[1] if moved and moved[0] == b else 0)
        L.append('    M%03X: start = $%04X, size = $2000, file = %%O, fill = yes, fillval = $FF;' % (b, st))
    L.append('}'); L.append('SEGMENTS {')
    for b in banks: L.append('    BANK_%03X: load = M%03X, type = ro;' % (b, b))
    L.append('}')
    return '\n'.join(L) + '\n'

def assemble(src_dirs, obj):
    inc = []
    for d in src_dirs: inc += ['-I', d]
    r = subprocess.run(['ca65', '-I', os.path.join(ROOT, 'include')] + inc + ['--bin-include-dir', ROOT,
                        os.path.join(src_dirs[0], 'main.s'), '-o', obj], capture_output=True, text=True)
    return r.returncode == 0, r.stderr.strip()

def link(obj, cfg, out):
    open(out + '.cfg', 'w').write(cfg)
    r = subprocess.run(['ld65', '-C', out + '.cfg', '-o', out, obj], capture_output=True, text=True)
    if r.returncode: return None, r.stderr.strip()
    return open(out, 'rb').read(), ''

class Module:
    """one module, generated and linked without changes"""
    def __init__(self, ctx, m, work):
        self.ctx, self.m = ctx, m
        self.banks = disasm.module_banks(ctx, m)
        self.dir = os.path.join(work, m['name'])
        self.base = os.path.join(self.dir, 'base')
        os.makedirs(self.base, exist_ok=True)
        self.plan = disasm.emit(ctx, m, self.base)
        self.obj = os.path.join(self.base, 'base.o')
        ok, err = assemble([self.base], self.obj)
        if not ok: sys.exit('%s: base assembly failed: %s' % (m['name'], err))
        data, err = link(self.obj, cfg_text(self.banks, ctx['origins']), os.path.join(self.base, 'base.bin'))
        if data is None: sys.exit('%s: base link failed: %s' % (m['name'], err))
        rom = ctx['R'].rom
        self.orig = b''.join(rom[b * BANK:(b + 1) * BANK] for b in self.banks)
        if data != self.orig: sys.exit('%s: unshifted module does not match baserom.bin' % m['name'])
        self.pos = {b: k * BANK for k, b in enumerate(self.banks)}    # bank -> offset in the linked image

def choose_points(ctx, plan, b, n, at=None):
    """(insertion offset, cut offset) inside bank b, or (None, reason)"""
    R, code = ctx['R'], ctx['code']
    org = ctx['origins'][b]; base = b * BANK
    labels = plan['labels']
    inside = lambda f: any((f - k) in code and code[f - k][3] > k for k in (1, 2))
    if at is not None:
        ins = at - org
        if not 0 < ins < BANK: return None, 'address $%04X is not inside the bank' % at
        if inside(base + ins): return None, 'address $%04X is inside an instruction' % at
    else:
        labs = sorted(f - base for f in labels if base < f < base + BANK)
        if not labs: return None, 'no label after the bank start'
        def routine(i):
            f = base + i
            if f not in code: return False
            prev = [f - k for k in (1, 2, 3) if (f - k) in code and code[f - k][3] == k]
            return not prev or code[prev[0]][0] in ('RTS', 'RTI', 'JMP')
        # branches that the inserted bytes would put out of reach
        rel = [(o - base + 2, o - base + 2 + (code[o][2] ^ 0x80) - 0x80) for o in range(base, base + BANK)
               if o in code and code[o][1] == 'rel']
        reach = lambda i: all(not (min(s, t) <= i <= max(s, t) and abs(t - s) + n > 127) for s, t in rel)
        ins = next((i for i in labs if routine(i) and reach(i)), None)
        if ins is None: ins = next((i for i in labs if base + i in code and reach(i)), None)
        if ins is None: ins = next((i for i in labs if reach(i)), None)
        if ins is None: return None, 'every label has a branch across it that %d bytes would put out of reach' % n
    # padding run
    need = max(n, 32)
    best = None
    pad = lambda i, v: R.rom[base + i] == v and not R.flags[base + i] and (base + i) not in code
    i = BANK - 1
    while i > ins:
        v = R.rom[base + i]
        if v not in (0x00, 0xFF) or not pad(i, v): i -= 1; continue
        j = i
        while j - 1 > ins and pad(j - 1, v): j -= 1
        if i + 1 - j >= need and not inside(base + j):
            cut = i + 1 - n
            if not any((base + k) in labels for k in range(cut, i + 1)):
                best = cut; break
        i = j - 1
    if best is None: return None, 'no padding run of %d bytes after the insertion point' % need
    return (ins, best), None

def reloc_fields(mod, b, origins):
    """{image position: 'lo'|'hi'|'word'} of the bytes that hold symbolic references into bank b"""
    K = (1, 0x100) if origins[b] < 0xC000 else (-1, -0x100)
    imgs = []
    for k in K:
        data, err = link(mod.obj, cfg_text(mod.banks, origins, (b, k)), os.path.join(mod.dir, 'k%03X_%d.bin' % (b, k & 0xFFFF)))
        if data is None: sys.exit('relink failed: ' + err)
        imgs.append(data)
    o = mod.orig
    d1 = [i for i in range(len(o)) if imgs[0][i] != o[i]]
    d2 = set(i for i in range(len(o)) if imgs[1][i] != o[i])
    s1 = set(d1)
    out = {}
    for i in sorted(s1 | d2):
        if i in out: continue
        if i in s1 and i not in d2 and (i + 1) in d2:
            out[i] = 'word'; out[i + 1] = 'word+1'
        elif i in s1 and i not in d2: out[i] = 'lo'
        else: out[i] = 'hi'
    return out

def find_line(path, cpu):
    """the source line of bank file path whose address comment is cpu, or the label line before it"""
    want = '%04X' % cpu
    try:
        for ln in open(path):
            if ln.rstrip().endswith('; ' + want): return ln.strip()
    except OSError: pass
    return ''

def test_bank(ctx, mod, b, n, at=None, verbose=False):
    """returns dict(bank, status, ...)"""
    R, code, origins = ctx['R'], ctx['code'], ctx['origins']
    res = dict(bank=b, module=mod.m['name'], problems=[], numeric=[], ambiguous=[])
    pts, why = choose_points(ctx, mod.plan, b, n, at)
    if pts is None:
        res['status'] = 'skipped'; res['why'] = why; return res
    ins, cut = pts
    org = origins[b]
    res.update(ins=org + ins, cut=org + cut, moved=cut - ins)
    d = os.path.join(mod.dir, 'shift_%03X' % b)
    os.makedirs(d, exist_ok=True)
    disasm.emit(ctx, mod.m, d, shift=dict(bank=b, ins=ins, n=n, cut=cut), write_banks=[b])
    obj = os.path.join(d, 'shift.o')
    ok, err = assemble([d, mod.base], obj)
    if not ok:
        res['status'] = 'fail'; res['problems'].append('assembly failed: ' + err.splitlines()[0]); return res
    new, err = link(obj, cfg_text(mod.banks, origins), os.path.join(d, 'shift.bin'))
    if new is None:
        res['status'] = 'fail'; res['problems'].append('link failed: ' + err.splitlines()[0]); return res
    res['image'] = new
    old = mod.orig
    P = mod.pos[b]
    lo_m, hi_m = org + ins, org + cut           # moved CPU range [lo_m, hi_m)
    moved = lambda v: lo_m <= v < hi_m
    def newpos(p):
        """image position of old image position p"""
        if P <= p < P + BANK:
            i = p - P
            if ins <= i < cut: return p + n
            if cut <= i < cut + n: return None          # removed padding
        return p
    rel = reloc_fields(mod, b, origins)
    explained = set()
    bad = []
    # symbolic fields into bank b
    for p, kind in rel.items():
        q = newpos(p)
        if q is None: continue
        if kind == 'word':
            if newpos(p + 1) != q + 1: continue           # straddles the cut: cannot happen for labels
            w = old[p] | old[p + 1] << 8
            want = w + n if moved(w) else w
            got = new[q] | new[q + 1] << 8
            explained.update((q, q + 1))
            if got != want: bad.append((p, 'symbolic word $%04X became $%04X, expected $%04X' % (w, got, want)))
        elif kind in ('lo', 'hi'):
            explained.add(q)
            ok_vals = {old[p]}
            if kind == 'lo': ok_vals.add((old[p] + n) & 0xFF)
            else: ok_vals.update(((old[p] + (n >> 8)) & 0xFF, (old[p] + (n >> 8) + 1) & 0xFF))
            if new[q] not in ok_vals: bad.append((p, 'symbolic %s byte $%02X became $%02X' % (kind, old[p], new[q])))
    # branches across the insertion point
    for i in range(BANK):
        f = b * BANK + i
        if f in code and code[f][1] == 'rel':
            t = (org + i + 2 + (code[f][2] - 256 if code[f][2] >= 128 else code[f][2])) & 0xFFFF
            if newpos(P + i + 1) is not None: explained.add(newpos(P + i + 1))
    # every other byte must be unchanged
    for p in range(len(old)):
        q = newpos(p)
        if q is None or q in explained: continue
        if new[q] != old[p]: bad.append((p, 'byte $%02X became $%02X' % (old[p], new[q])))
    for p, msg in bad[:200]:
        bb = mod.banks[p // BANK]; cpu = origins[bb] + p % BANK
        res['problems'].append('$%06X %s:$%04X %s  [%s]' % (bb * BANK + p % BANK, '%03X' % bb, cpu, msg,
                               find_line(os.path.join(mod.base, 'bank_%03X.s' % bb), cpu)))
    res['nbad'] = len(bad)
    # numeric references into the moved range
    unique_win = [x for x in mod.banks if origins[x] == org]
    for fld in mod.plan['fields']:
        f, size, v, sym, how, why = fld
        if sym or not moved(v): continue
        fb = f // BANK
        sees = (fb == b or (org >= 0xC000) or (len(unique_win) == 1 and origins[fb] != org)) and \
            why not in ('unconfirmed', 'shared')
        line = find_line(os.path.join(mod.base, 'bank_%03X.s' % fb), origins[fb] + f % BANK - (how == 'operand'))
        txt = '$%06X %03X:$%04X %s $%04X  [%s]' % (f, fb, origins[fb] + f % BANK, how, v, line)
        if sees: res['numeric'].append(txt)
        else: res['ambiguous'].append(txt)
    res['status'] = 'pass' if not bad and not res['numeric'] else 'fail'
    return res

# ------------------------------------------------------------------ dynamic test
def launch_rom(rom, game):
    """playgame.py's patched ROM: game's launch bytes in the first menu entry"""
    rom = bytearray(rom)
    first = vg.menu_lists()[0][0]
    for tab in (vg.T_SUBGAME, vg.T_CHRBASE, vg.T_2018, vg.T_201A, vg.T_410A, vg.T_410B, vg.T_4106, vg.T_4100):
        base = 0x07C000 + tab - 0xC000
        rom[base + first] = rom[base + game]
    hdr = bytes([0x4E, 0x45, 0x53, 0x1A, 0x00, 0x00, 0x00, 0x0B, 0x01, 0x01, 0, 0, 0, 0x08, 0, 0])
    return hdr + bytes(rom)

def events(frames, seed):
    """the input of tools/playgame.py (menu launch, Start, random play)"""
    ev = ['300-305:A', '360-364:A', '610-614:A']
    start = 730
    rnd = random.Random(seed)
    ev.append('%d-%d:Start' % (start, start + 5))
    t = start + 300
    moves = ['Left', 'Right', 'Up', 'Down', 'A', 'B', 'A+Left', 'A+Right', 'A+Up', 'B+Up', 'A+B', 'Up+Right', 'Up+Left', 'Down+A', '']
    while t < frames - 10:
        d = rnd.randint(6, 90); m = rnd.choice(moves)
        if m: ev.append('%d-%d:%s' % (t, t + d - 1, m))
        t += d + rnd.randint(0, 4)
    return ';'.join(ev)

def run_hashes(furb, path, frames, seed):
    r = subprocess.run([furb, path, '--frames', str(frames), '--input', events(frames, seed), '--hashes',
                        '--no-save', '--quiet'], capture_output=True, text=True, timeout=3600)
    return [ln.split()[1] for ln in r.stdout.splitlines() if len(ln.split()) == 2]

def dynamic(ctx, mod, res, game, frames, seed, furb, work):
    rom = bytearray(ctx['R'].rom)
    for k, b in enumerate(mod.banks):
        rom[b * BANK:(b + 1) * BANK] = res['image'][k * BANK:(k + 1) * BANK]
    a = os.path.join(work, 'orig_%d.nes' % game); s = os.path.join(work, 'shift_%03X_%d.nes' % (res['bank'], game))
    open(a, 'wb').write(launch_rom(ctx['R'].rom, game)); open(s, 'wb').write(launch_rom(rom, game))
    key = (game, frames, seed)
    if key not in _orig_hashes: _orig_hashes[key] = run_hashes(furb, a, frames, seed)
    ha = _orig_hashes[key]; hs = run_hashes(furb, s, frames, seed)
    diff = [i for i in range(min(len(ha), len(hs))) if ha[i] != hs[i]]
    return len(ha), diff

_orig_hashes = {}

# ------------------------------------------------------------------ main
_G = None
def job(item):
    ctx, a, at = _G
    mods = ctx['mods']
    m = next(m for m in mods if m['name'] == item[0])
    name, banks = item
    m = next(m for m in mods if m['name'] == name)
    mod = Module(ctx, m, a.work)
    out = []
    for b in banks:
        if a.list:
            pts, why = choose_points(ctx, mod.plan, b, a.n, at)
            org = ctx['origins'][b]
            out.append(dict(bank=b, module=name, status='list', why=why if pts is None else
                            'insert at $%04X, cut at $%04X (%d bytes move)' % (org + pts[0], org + pts[1], pts[1] - pts[0])))
            continue
        r = test_bank(ctx, mod, b, a.n, at, a.verbose)
        if a.run is not None and r.get('image'):
            game = m['games'][0] if a.run == 'auto' and m['games'] else int(a.run) if a.run != 'auto' else 0
            nfr, diff = dynamic(ctx, mod, r, game, a.frames, a.seed, a.furb, a.work)
            r['dynamic_ok'] = not diff
            r['dynamic'] = 'game %d, %d frames, %s' % (game, nfr, 'all hashes equal' if not diff else
                '%d frames differ (first %d, last %d)' % (len(diff), diff[0], diff[-1]))
        r.pop('image', None)
        out.append(r)
    return out

def main():
    ap = argparse.ArgumentParser(description='shift test (see the module docstring)')
    ap.add_argument('banks', nargs='*', help='bank numbers (hex)')
    ap.add_argument('--module', action='append', default=[])
    ap.add_argument('--all', action='store_true')
    ap.add_argument('-n', type=int, default=16, help='bytes to insert (default 16)')
    ap.add_argument('--at', help='insertion address (hex CPU address; one bank only)')
    ap.add_argument('--jobs', type=int, default=os.cpu_count() or 1)
    ap.add_argument('--work', default=os.path.join(ROOT, 'build', 'shifttest'))
    ap.add_argument('--verbose', '-v', action='store_true')
    ap.add_argument('--list', action='store_true')
    ap.add_argument('--run', metavar='GAME', help="dynamic test: launch-table index, or 'auto' for the module's (first) game")
    ap.add_argument('--frames', type=int, default=6000)
    ap.add_argument('--seed', type=int, default=1)
    ap.add_argument('--furb', default=FURB, help='furb_cli binary (default $FURB_CLI or furb_cli on the PATH)')
    ap.add_argument('--numeric', action='store_true',
                    help='generate the source the way disasm.py did before references were made symbolic (for comparison)')
    a = ap.parse_args()
    if a.numeric: disasm.SYMBOLIC = False
    ctx = disasm.prepare()
    mods, owner = ctx['mods'], ctx['owner']
    want = [int(x, 16) for x in a.banks]
    for nm in a.module:
        m = next((m for m in mods if m['name'] == nm), None)
        if m is None: sys.exit('no module ' + nm)
        want += disasm.module_banks(ctx, m)
    if a.all: want = list(range(disasm.NBANKS))
    if not want: ap.error('give banks, --module or --all')
    at = int(a.at, 16) if a.at else None
    if at is not None and len(want) != 1: ap.error('--at needs exactly one bank')
    os.makedirs(a.work, exist_ok=True)
    bymod = collections.OrderedDict()
    for b in want: bymod.setdefault(owner[b]['name'], []).append(b)
    global _G
    _G = (ctx, a, at)
    items = list(bymod.items())
    if a.jobs > 1 and len(items) > 1:
        import multiprocessing as mp
        with mp.get_context('fork').Pool(a.jobs) as pool:
            results = [r for rs in pool.imap(job, items) for r in rs]
    else:
        results = [r for it in items for r in job(it)]
    tally = collections.Counter(); per = collections.defaultdict(collections.Counter)
    for r in results:
        b = r['bank']; st = r['status']
        if st == 'list':
            print('%03X %-24s %s' % (b, r['module'], r['why'])); continue
        if st == 'skipped':
            tally['skipped'] += 1; per[r['module']]['skipped'] += 1
            if a.verbose: print('%03X %-24s skipped: %s' % (b, r['module'], r['why']))
            continue
        clean = st == 'pass' and not r['ambiguous']
        key = 'clean' if clean else st
        tally[key] += 1; per[r['module']][key] += 1
        head = '%03X %-24s %-5s insert $%04X, %4d bytes move; %d unexplained, %d numeric, %d ambiguous' % (
            b, r['module'], 'PASS' if st == 'pass' else 'FAIL', r.get('ins', 0), r.get('moved', 0),
            r.get('nbad', 0), len(r['numeric']), len(r['ambiguous']))
        if 'dynamic' in r:
            head += '; dynamic: ' + r['dynamic']
            tally['dyn_ok' if r['dynamic_ok'] else 'dyn_bad'] += 1
        print(head)
        show = a.verbose or len(want) <= 4
        for p in r['problems'][:None if show else 3]: print('    differs:   ' + p)
        for p in r['numeric'][:None if show else 3]: print('    numeric:   ' + p)
        for p in r['ambiguous'][:None if show else 0]: print('    ambiguous: ' + p)
    if not a.list:
        tested = tally['clean'] + tally['pass'] + tally['fail']
        print('banks tested %d: pass %d (%d without ambiguous references), fail %d; skipped %d' %
              (tested, tally['clean'] + tally['pass'], tally['clean'], tally['fail'], tally['skipped']))
        if tally['dyn_ok'] + tally['dyn_bad']:
            print('dynamic tests: %d with equal frame hashes, %d with differences' % (tally['dyn_ok'], tally['dyn_bad']))
        if len(per) > 1:
            for name, c in per.items():
                print('  %-24s pass %2d (clean %2d)  fail %2d  skipped %2d' % (name, c['clean'] + c['pass'], c['clean'], c['fail'], c['skipped']))

if __name__ == '__main__':
    main()
