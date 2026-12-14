#!/usr/bin/env python3
"""Which bank is mapped when a reference into a switchable bank is used: run-time
evidence for the references tools/disasm.py cannot place from the code alone.

usage: banklog.py run FURB_CLI OUTDIR [--games 0-49] [--hidden] [--pause] [--frames N] [--seed S] [--jobs J]
       banklog.py write LOG [LOG ...]

In a module, an address at $8000-$BFFF can lie in several banks: those the game
maps at that window.  Where the code does not show which (the fixed bank reads
or calls into whatever bank is mapped, or builds a pointer that code elsewhere
reads), disasm.py leaves the address a number.  This tool settles them by
watching the game run.

run    plays each launch index (the menu launch and the random play of
       tools/playgame.py, as tools/shifttest.py --run does) in a furb_cli patched
       with tools/furb_banklog_patch.py, and writes OUTDIR/g<N>.txt (--hidden: also
       the shared engine's hidden game, OUTDIR/hidden.txt).  These logs are not
       kept in the repository.
write  reads such logs and writes data/banks/<module>.txt: for every reference
       disasm.py finds ambiguous, the banks it reached in the logs.
         operands      the bank of the effective address (R records)
         immediate     the bank a pointer built by LDA #< / LDA #> pointed into when
         pairs         it was read through ((zp),Y, (zp,X), JMP (ind)), with both
                       bytes traced back to the two immediates (P records)
         data words    the same, for a pointer word loaded from ROM
       A reference that reached several banks keeps the name the file already
       gives it, or gets one (Shared<address>); disasm.py then writes it as that
       name, an equate, with an assertion in each of those banks that its table
       starts at the address.  References no log reached are listed as comments.
"""
import os, sys, re, argparse, collections, subprocess, tempfile, random
HERE = os.path.dirname(os.path.abspath(__file__)); ROOT = os.path.normpath(os.path.join(HERE, '..'))
sys.path.insert(0, HERE)
import disasm, m6502, vgpocket as vg

BANK = disasm.BANK
DIR = os.path.join(ROOT, 'data', 'banks')

# ------------------------------------------------------------------ run
def launch_rom(rom, game, sub=None):
    """tools/playgame.py's patched ROM: game's launch bytes in the first menu entry"""
    rom = bytearray(rom)
    first = vg.menu_lists()[0][0]
    for tab in (vg.T_SUBGAME, vg.T_CHRBASE, vg.T_2018, vg.T_201A, vg.T_410A, vg.T_410B, vg.T_4106, vg.T_4100):
        base = 0x07C000 + tab - 0xC000
        rom[base + first] = rom[base + game]
    if sub is not None: rom[0x07C000 + vg.T_SUBGAME - 0xC000 + first] = sub
    hdr = bytes([0x4E, 0x45, 0x53, 0x1A, 0x00, 0x00, 0x00, 0x0B, 0x01, 0x01, 0, 0, 0, 0x08, 0, 0])
    return hdr + bytes(rom)

def events(frames, seed, pause=False):
    """the input of tools/playgame.py (menu launch, Start, random play); pause: also
    Start every 2000 frames, and again 120 frames later (most games pause on Start)"""
    ev = ['300-305:A', '360-364:A', '610-614:A', '730-735:Start']
    if pause:
        for t in range(3000, frames - 200, 2000): ev += ['%d-%d:Start' % (t, t + 5), '%d-%d:Start' % (t + 120, t + 125)]
    rnd = random.Random(seed)
    t = 1030
    moves = ['Left', 'Right', 'Up', 'Down', 'A', 'B', 'A+Left', 'A+Right', 'A+Up', 'B+Up', 'A+B', 'Up+Right', 'Up+Left', 'Down+A', '']
    while t < frames - 10:
        d = rnd.randint(6, 90); m = rnd.choice(moves)
        if m: ev.append('%d-%d:%s' % (t, t + d - 1, m))
        t += d + rnd.randint(0, 4)
    return ';'.join(ev)

def run_one(job):
    furb, out, name, game, sub, frames, seed, pause = job
    nes = os.path.join(out, name + '.nes')
    open(nes, 'wb').write(launch_rom(vg.rom(), game, sub))
    subprocess.run([furb, nes, '--frames', str(frames), '--input', events(frames, seed, pause),
                    '--banklog', os.path.join(out, name + '.txt'), '--no-save', '--quiet'],
                   check=True, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
    os.remove(nes)
    return name

def run(a):
    os.makedirs(a.outdir, exist_ok=True)
    lo, _, hi = a.games.partition('-')
    games = range(int(lo), int(hi or lo) + 1)
    jobs = [(a.furb, a.outdir, 'g%d' % g, g, None, a.frames, a.seed + g, a.pause) for g in games]
    if a.hidden: jobs.append((a.furb, a.outdir, 'hidden', 0, 4, a.frames, a.seed + 98, a.pause))
    import multiprocessing as mp
    with mp.Pool(a.jobs) as pool:
        for name in pool.imap_unordered(run_one, jobs): print(name, 'done')

# ------------------------------------------------------------------ write
def read_logs(paths):
    """R {site: {target: runs}}, P {(lo tag, hi tag): {target: runs}}, M {site: {(bank $8000, bank $A000): runs}}"""
    R = collections.defaultdict(lambda: collections.defaultdict(set))
    P = collections.defaultdict(lambda: collections.defaultdict(set))
    M = collections.defaultdict(lambda: collections.defaultdict(set))
    for p in paths:
        name = re.sub(r'_s\d+$', '', os.path.splitext(os.path.basename(p))[0])
        for line in open(p):
            w = line.split()
            if w[0] == 'R': R[int(w[1], 16)][int(w[2], 16)].add(name)
            elif w[0] == 'P': P[(int(w[1], 16), int(w[2], 16))][int(w[3], 16)].add(name)
            elif w[0] == 'M': M[int(w[1], 16)][(int(w[2], 16), int(w[3], 16))].add(name)
    return R, P, M

def old_names():
    """{(module, bank, cpu): name} of the files there are; the name '-' (BANK CPU - ; why) marks a
    value found by reading the code to be no address, and such lines are kept as they are"""
    out = {}
    for mod, rows in disasm.bank_notes().items():
        for bk, cpu, tbs, name, note in rows:
            if name: out[(mod, bk, cpu)] = name if name != '-' else '%03X %04X - ; %s' % (bk, cpu, note)
    return out

def runs_text(runs):
    def key(r):
        m = re.match(r'g(\d+)$', r)
        return (0, int(m.group(1))) if m else (1, r)
    rs = sorted(runs, key=key)
    return ', '.join(rs[:4]) + (' and %d more' % (len(rs) - 4) if len(rs) > 4 else '')

def write(a):
    names = old_names()
    R, P, M = read_logs(a.logs)
    # the manual lines ('-': no address) from the start; then passes: a reference placed by the
    # logs can lead disasm.py to tables, and the records those hold, with new ambiguous references
    manual = collections.defaultdict(dict)
    for (mod, bk, c), nm in names.items():
        if nm.startswith('%03X %04X - ;' % (bk, c)): manual[mod][(bk, c)] = nm
    acc = collections.defaultdict(dict)      # module -> {(bank, cpu): [bank, cpu, banks, address, text, runs, name]}
    def notes():
        out = collections.defaultdict(list)
        for mod, rows in acc.items():
            for r in rows.values(): out[mod].append((r[0], r[1], r[2], r[6], ''))
        for mod, rows in manual.items():
            for (bk, c) in rows: out[mod].append((bk, c, [], '-', ''))
        return dict(out)
    disasm._bank_notes = notes()
    ctx = disasm.prepare()
    origins, owner, code = ctx['origins'], ctx['owner'], ctx['code']
    tmp = tempfile.mkdtemp()
    unseen = {}
    words = False
    for _ in range(8):
        grew = 0
        for m in ctx['mods']:
            n, unseen[m['name']] = module_rows(ctx, m, tmp, R, P, M, acc[m['name']], words)
            grew += n
            name_groups(m, acc[m['name']], names)
        disasm._bank_notes = notes()
        # the pointer words no code reading finds, once the references are all placed
        if not grew:
            if words: break
            words = True
    os.makedirs(DIR, exist_ok=True)
    total = collections.Counter()
    for m in ctx['mods']:
        rows = sorted(acc[m['name']].values(), key=lambda r: (r[0], r[1]))
        total['one'] += sum(1 for r in rows if len(r[2]) == 1); total['several'] += sum(1 for r in rows if len(r[2]) > 1)
        total['not an address'] += len(manual[m['name']]); total['unseen'] += len(unseen[m['name']])
        lines = ['%03X %04X %s%s ; %s: bank%s %s, seen in %s' % (
                 bk, c, ','.join('%03X' % x for x in tbs), ' ' + name if name else '', desc,
                 's' if len(tbs) > 1 else '', ', '.join('%03X' % x for x in tbs), runs_text(runs))
                 for bk, c, tbs, v, desc, runs, name in rows]
        lines += [manual[m['name']][k] for k in sorted(manual[m['name']])] + unseen[m['name']]
        path = os.path.join(DIR, m['name'] + '.txt')
        if not lines:
            if os.path.exists(path): os.remove(path)
            continue
        head = ['; %s: banks mapped at run time where a reference into a switchable bank is used' % m['title'],
                '; (tools/banklog.py write; format in data/banks/README.md)']
        open(path, 'w').write('\n'.join(head + lines) + '\n')
    print('references placed in one bank: %d, read from several banks: %d, not an address: %d, not reached: %d' %
          (total['one'], total['several'], total['not an address'], total['unseen']))

def module_rows(ctx, m, tmp, R, P, M, rows, words=False):
    """add to rows the ambiguous references of module m that the logs place; returns (how many
    were added, comment lines for those no log reached)"""
    origins, code = ctx['origins'], ctx['code']
    plan = disasm.emit(ctx, m, os.path.join(tmp, m['name']))
    X = plan['xref']; labels = plan['labels']
    mine = set(disasm.module_banks(ctx, m))
    his = {lo: hi for lo, hi, v, bb, sh in X.pairs_imm}
    def routine(f):
        """the nearest named label at or before f in its bank"""
        for g in range(f, f // BANK * BANK - 1, -1):
            nm = labels.get(g)
            if nm and not re.match(r'(L[0-9A-F]{4}|B[0-9A-F]{3}_[0-9A-F]{4})(_\d+)?$', nm): return nm
        return None
    def cpu(f): return origins[f // BANK] + f % BANK
    added = 0; unseen = []
    for f, size, v, sym, kind, how in plan['fields']:
        if sym or how != 'ambiguous': continue
        win = v & 0xE000
        if kind == 'operand':
            site = f - 1
            mn, mode, arg, n = code[site]
            what = m6502.fmt(mn, mode, arg, cpu(site), lambda *x: None)
            seen = collections.defaultdict(set)
            for t, rs in R.get(site, {}).items():
                if t // BANK in mine and origins[t // BANK] == win: seen[t // BANK] |= rs
            if not seen and mn not in ('JSR', 'JMP'):
                # not reached: the banks mapped at the window when the instruction just before it
                # ran, if it falls through to it with no call, jump or label in between
                g = site
                for _ in range(8):
                    prev = [g - k for k in (1, 2, 3) if (g - k) in code and code[g - k][3] == k]
                    if not prev or g in labels: break
                    g = prev[0]
                    pm, pmode, parg, pn = code[g]
                    if pm in ('JSR', 'JMP', 'RTS', 'RTI', 'BRK') or pm in disasm.ROM_WRITES and (parg or 0) >= 0x4100: break
                    for (b8, ba), rs in M.get(g, {}).items():
                        x = b8 if win == 0x8000 else ba
                        if x in mine and origins[x] == win: seen[x] |= rs
                    if seen:
                        what += ' (not reached; banks mapped at $%04X when $%04X %s ran)' % (win, cpu(g), pm)
                        break
        else:
            if kind == 'immediate pair':
                site = f - 1; key = (site + 2, his[site] + 2)
                what = 'LDA #<$%04X / LDA #>$%04X' % (v, v)
            else:
                site = f; key = (f + 1, f + 2)
                what = '.addr $%04X (%s)' % (v, kind)
            seen = collections.defaultdict(set)
            for t, rs in P.get(key, {}).items():
                if t // BANK in mine and origins[t // BANK] == win and t % BANK == v & 0x1FFF:
                    seen[t // BANK] |= rs
        bk = site // BANK
        where = routine(site)
        desc = '%s%s' % (what, ' in %s' % where if where else '')
        if not seen:
            unseen.append('; %03X %04X  not reached in the logs: %s' % (bk, cpu(site), desc))
            continue
        if (bk, cpu(site)) not in rows:
            rows[(bk, cpu(site))] = [bk, cpu(site), sorted(seen), v, desc, set().union(*seen.values()), None]
            added += 1
    # data words the game read as a pointer (both bytes loaded from ROM side by side, then read
    # through), that disasm.py has not found: it writes them as .addr items
    rom = ctx['R'].rom
    for (tl, th), tg in P.items() if words else ():
        w = tl - 1
        if not tl or th != tl + 1 or w // BANK not in mine or (w + 1) // BANK != w // BANK: continue
        if w in X.items or not (X.data_ok(w) and X.data_ok(w + 1)) or (w // BANK, cpu(w)) in rows: continue
        v = rom[w] | rom[w + 1] << 8
        seen = collections.defaultdict(set)
        for t, rs in tg.items():
            if t // BANK in mine and origins[t // BANK] == v & 0xE000 and t % BANK == v & 0x1FFF: seen[t // BANK] |= rs
        if len(seen) != 1: continue
        where = routine(w)
        rows[(w // BANK, cpu(w))] = [w // BANK, cpu(w), sorted(seen), v,
                                     '.addr $%04X (pointer word read at run time, not found in the code)%s' % (v, ' after %s' % where if where else ''),
                                     set().union(*seen.values()), None]
        added += 1
    return added, unseen

def name_groups(m, rows, names):
    """names for the references that reached several banks: the name the file gives, else
    Shared<address> for each run of addresses less than $200 apart in one window (one table:
    $8001, $8002 and $8101 read entries 0-127 and 128-255 of the table at $8001)"""
    multi = sorted((r for r in rows.values() if len(r[2]) > 1), key=lambda r: r[3])
    groups = []
    for r in multi:
        if groups and r[3] & 0xE000 == groups[-1][-1][3] & 0xE000 and r[3] - groups[-1][-1][3] < 0x200:
            groups[-1].append(r)
        else: groups.append([r])
    for grp in groups:
        given = [names[(m['name'], r[0], r[1])] for r in grp if (m['name'], r[0], r[1]) in names]
        for r in grp: r[6] = names.get((m['name'], r[0], r[1])) or (given[0] if given else 'Shared%04X' % grp[0][3])

def main():
    ap = argparse.ArgumentParser(description='run-time bank evidence (see the module docstring)')
    sub = ap.add_subparsers(dest='cmd', required=True)
    r = sub.add_parser('run')
    r.add_argument('furb'); r.add_argument('outdir')
    r.add_argument('--games', default='0-49'); r.add_argument('--hidden', action='store_true')
    r.add_argument('--frames', type=int, default=20000); r.add_argument('--seed', type=int, default=1)
    r.add_argument('--pause', action='store_true', help='also press Start every 2000 frames (pause and resume)')
    r.add_argument('--jobs', type=int, default=os.cpu_count() or 1)
    w = sub.add_parser('write')
    w.add_argument('logs', nargs='+')
    a = ap.parse_args()
    run(a) if a.cmd == 'run' else write(a)

if __name__ == '__main__':
    main()
