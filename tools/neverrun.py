#!/usr/bin/env python3
"""List the code that is decoded but was never seen running, and how the game could get to it.

Every instruction of tools/disasm.py without the opcode flag in data/vgpocket.cdl.gz belongs to
a "block": the never-run instructions that lie next to each other in the ROM.  A block's entries
are its instructions that something outside the block leads to.  Classes, from the code alone:

  gated      executed code leads into it: the side of a branch that no recording took, a call or
             jump after one, or an entry of a jump or pointer table that executed code uses.
             The recordings may just not have got there, or the condition may be impossible:
             that needs reading.
  chained    only never-run code of a gated (or chained) block leads into it
  orphan     nothing executed leads to it, directly or through other never-run code

"shared" marks a block whose instructions (operands left out) ran in another game or elsewhere
in the same one, so it is library code the other place uses.

data/neverrun/<module>.txt holds the verdict for each piece of this code (format in its README.md):
reachable (a player can make it run), dead or undetermined, with the reason.  The list prints them;
--check reports code without a verdict and verdicts on code that has since been seen running.

usage: neverrun.py [MODULE ...] [--min N] [--summary] [--check]
"""
import argparse, collections, os, sys
HERE = os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0, HERE)
import disasm, symbols
from disasm import BANK, BRANCH, FLOW_END

VERDICTS = ('reachable', 'dead', 'undetermined')

def read_verdicts():
    """{file offset: (verdict, reason)} for every byte covered by data/neverrun/*.txt"""
    out = {}
    d = os.path.join(os.path.dirname(HERE), 'data', 'neverrun')
    if not os.path.isdir(d): return out
    for name in sorted(os.listdir(d)):
        if not name.endswith('.txt'): continue
        for line in open(os.path.join(d, name)):
            body, _, why = line.partition(';')
            w = body.split()
            if len(w) < 3 or w[0].startswith('#'): continue
            if w[2] not in VERDICTS: sys.exit('%s: unknown verdict in: %s' % (name, line.strip()))
            for k in range(int(w[0], 16), int(w[1], 16)): out[k] = (w[2], why.strip())
    return out

def totals(code, flags, verdicts=None):
    """bytes of never-run code per verdict ('' = none given)"""
    v = read_verdicts() if verdicts is None else verdicts
    c = collections.Counter()
    for f, ins in code.items():
        if not flags[f] & 1: c[v.get(f, ('',))[0]] += ins[3]
    return c

def check(ctx):
    v = read_verdicts(); flags = ctx['R'].flags; code = ctx['code']
    none = sorted(f for f in code if not flags[f] & 1 and f not in v)
    ran = sorted(f for f in code if flags[f] & 1 and f in v)
    for what, l in (('no verdict', none), ('has a verdict but was seen running', ran)):
        for f in l[:40]: print('%06X %s: %s' % (f, ctx['owner'][f // BANK]['name'], what))
        if len(l) > 40: print('... %d more' % (len(l) - 40))
    c = totals(code, flags, v)
    print(', '.join('%s %d bytes' % (k or 'no verdict', n) for k, n in c.most_common()))
    return not none and not ran

def sig(ins):
    mn, mode, arg, n = ins
    return (mn, mode, arg) if mode in ('imm', 'rel') else (mn, mode)

class Module:
    def __init__(self, ctx, m):
        self.ctx, self.m = ctx, m
        self.R, self.code = ctx['R'], ctx['code']
        self.banks = disasm.module_banks(ctx, m)
        labels = {}
        for f in self.code:
            if ctx['owner'][f // BANK] is m:
                nm = symbols.name_for(m, f, self.cpu(f))
                if nm: labels[f] = nm
        self.labels = labels
        self.x = disasm.Xref(self.R, m, self.banks, ctx['origins'], self.code, ctx['owner'],
                             ctx['jtables'], labels)
        self.x.find()
        self.mine = sorted(f for f in self.code if ctx['owner'][f // BANK] is m)
        self.edges()

    def cpu(self, f): return self.ctx['origins'][f // BANK] + f % BANK
    def ran(self, f): return bool(self.R.flags[f] & 1)

    def targets(self, f, t):
        """[file offsets] of CPU address t seen from instruction f, and whether that is certain"""
        g, how = self.x.resolve(f // BANK, t, f)
        if g is not None: return ([g] if g in self.code else []), True
        rt = [b * BANK + (t & 0x1FFF) for b in self.x.run_banks(f, t)]
        c = rt or [b * BANK + (t & 0x1FFF) for b in self.x.win.get(t & 0xE000, [])]
        return [g for g in c if g in self.code], bool(rt)

    def edges(self):
        """preds: {target: [(source, how)]}; how: next, branch, call, jump, table, pointer
        (with '?' when the bank is not certain)"""
        self.preds = collections.defaultdict(list)
        self.succ = collections.defaultdict(list)
        def add(s, t, how):
            self.preds[t].append((s, how)); self.succ[s].append(t)
        for f in self.mine:
            mn, mode, arg, n = self.code[f]
            inline = f in self.ctx['jtables']
            if mn in BRANCH:
                t = f + 2 + (arg - 256 if arg >= 128 else arg)
                if t in self.code: add(f, t, 'branch')
            if mn in ('JSR', 'JMP') and mode == 'abs':
                ts, sure = self.targets(f, arg)
                for t in ts: add(f, t, ('call' if mn == 'JSR' else 'jump') + ('' if sure else '?'))
            if inline:
                for w, t, a in self.ctx['jtables'][f]:
                    if t in self.code: add(f, t, 'table')
            elif mn not in FLOW_END and f + n in self.code: add(f, f + n, 'next')
        # words and byte pairs in data or code that hold a code address (pointer tables)
        self.pointers = collections.defaultdict(list)
        for off, it in self.x.items.items():
            size, kind, value, bank = it[:4]
            if kind != 'addr': continue
            t = self.x.item_file.get(off)
            if t is None: t, _ = self.x.resolve(bank if bank is not None else off // BANK, value, off)
            if t is not None and t in self.code: self.pointers[t].append(off)

    def blocks(self):
        out = []; cur = None
        for f in self.mine:
            if self.ran(f): continue
            if cur and f == cur[-1] + self.code[cur[-1]][3]: cur.append(f)
            else:
                cur = [f]; out.append(cur)
        return out

    def classify(self):
        bl = self.blocks()
        owner = {f: i for i, b in enumerate(bl) for f in b}
        live = {}                                   # never-run instruction -> depth of the path to it
        first = [f for f in owner if any(self.ran(s) and self.how_ok(s, h, f) for s, h in self.preds[f])]
        # an entry of a pointer table some word of which was read as data
        tab = {f for f in owner for w in self.pointers.get(f, ()) if self.table_read(w)}
        seen = set(first) | tab
        work = list(seen)
        while work:
            f = work.pop()
            for t in self.succ[f]:
                if t in owner and t not in seen: seen.add(t); work.append(t)
        res = []
        for i, b in enumerate(bl):
            gates = []
            for f in b:
                for s, h in self.preds[f]:
                    if owner.get(s) != i and self.ran(s): gates.append((f, s, h))
                if f in tab:
                    gates.append((f, next(w for w in self.pointers[f] if self.table_read(w)), 'pointer'))
            ents = [(f, s, h) for f in b for s, h in self.preds[f] if s in owner and owner[s] != i]
            n = sum(self.code[f][3] for f in b)
            dead = sum(self.code[f][3] for f in b if f not in seen)
            cls = 'gated' if gates else 'chained' if any(f in seen for f in b) else 'orphan'
            res.append(dict(ins=b, start=b[0], size=n, dead=dead, cls=cls, gates=gates, ents=ents,
                            names=[self.labels[f] for f in b if f in self.labels]))
        return res

    def how_ok(self, s, how, f): return not how.endswith('?')

    def table_read(self, w):
        fl = self.R.flags
        return any(0 <= w + d < len(fl) and fl[w + d] & 4 for d in (-2, -1, 0, 1, 2, 3))

def shared_index(ctx, k=4):
    """signatures of k consecutive executed instructions -> set of modules"""
    code, R, owner = ctx['code'], ctx['R'], ctx['owner']
    idx = collections.defaultdict(set)
    for f in code:
        s = []; g = f
        for _ in range(k):
            if g not in code or not R.flags[g] & 1: break
            s.append(sig(code[g])); g += code[g][3]
        if len(s) == k: idx[tuple(s)].add(owner[f // BANK]['name'])
    return idx

def shared(ctx, idx, b, k=4):
    """share of a block's k-instruction runs that ran somewhere, and one module where"""
    s = [sig(ctx['code'][f]) for f in b]
    if len(s) < k: return 0.0, set()
    hits = [idx.get(tuple(s[i:i + k]), set()) for i in range(len(s) - k + 1)]
    c = collections.Counter(x for h in hits for x in h)
    return sum(1 for h in hits if h) / len(hits), {x for x, _ in c.most_common(2)}

def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument('modules', nargs='*'); ap.add_argument('--min', type=int, default=1)
    ap.add_argument('--summary', action='store_true'); ap.add_argument('--check', action='store_true')
    a = ap.parse_args()
    ctx = disasm.prepare()
    if a.check: sys.exit(0 if check(ctx) else 1)
    verdicts = read_verdicts()
    idx = shared_index(ctx)
    tot = collections.Counter()
    for m in ctx['mods']:
        if a.modules and m['name'] not in a.modules: continue
        M = Module(ctx, m)
        c = collections.Counter()
        rows = M.classify()
        for r in rows:
            r['shared'], r['where'] = shared(ctx, idx, r['ins'])
            sh = r['shared'] >= 0.9
            c[r['cls'] + (' shared' if sh else '')] += r['size']; c['total'] += r['size']; c['blocks'] += 1
        tot.update(c)
        print('%s: %d bytes in %d blocks; ' % (m['name'], c['total'], c['blocks']) +
              ', '.join('%s %d' % (k, v) for k, v in sorted(c.items()) if k not in ('total', 'blocks')))
        if a.summary: continue
        for r in rows:
            if r['size'] < a.min: continue
            f = r['start']
            w = '; '.join('$%04X from $%04X:%03X %s' % (M.cpu(t), M.cpu(s), s // BANK, h)
                          for t, s, h in (r['gates'] or r['ents'])[:3])
            vs = ','.join(sorted({verdicts[x][0] for x in r['ins'] if x in verdicts})) or '?'
            print('  %06X %03X:%04X %5d %-7s %-9s %s %s%s' % (f, f // BANK, M.cpu(f), r['size'], r['cls'], vs,
                  'shared(%s)' % ','.join(sorted(r['where'])) if r['shared'] >= 0.9 else '-',
                  ' '.join(r['names'][:3]), ' <- ' + w if w else ''))
    print('total: %d bytes in %d blocks; ' % (tot['total'], tot['blocks']) +
          ', '.join('%s %d' % (k, v) for k, v in sorted(tot.items()) if k not in ('total', 'blocks')))

if __name__ == '__main__':
    main()
