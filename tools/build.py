#!/usr/bin/env python3
"""Assemble src/ with ca65/ld65 into build/vgpocket.bin and compare with baserom.bin.
usage: tools/build.py [--nes] [--src DIR]
--nes also writes build/vgpocket.nes with an NES 2.0 header; --src assembles another
generated tree (tools/disasm.py --out DIR) into DIR/build instead of src/ into build/"""
import os, sys, subprocess, hashlib
HERE = os.path.dirname(os.path.abspath(__file__)); ROOT = os.path.normpath(os.path.join(HERE, '..'))
sys.path.insert(0, HERE)
import vgpocket as vg
SRC = sys.argv[sys.argv.index('--src') + 1] if '--src' in sys.argv else os.path.join(ROOT, 'src')
B = os.path.join(SRC, 'build') if '--src' in sys.argv else os.path.join(ROOT, 'build')
os.makedirs(B, exist_ok=True)
mods = [l.split()[0] for l in open(os.path.join(SRC, 'modules.txt'))]
objs = []
for m in mods:
    o = os.path.join(B, m + '.o')
    subprocess.run(['ca65', '-I', os.path.join(ROOT, 'include'), '-I', os.path.join(SRC, m),
                    '--bin-include-dir', ROOT, os.path.join(SRC, m, 'main.s'), '-o', o], check=True)
    objs.append(o)
out = os.path.join(B, 'vgpocket.bin')
subprocess.run(['ld65', '-C', os.path.join(ROOT, 'vgpocket.cfg'), '-o', out] + objs, check=True)
data = open(out, 'rb').read()
h = hashlib.sha1(data).hexdigest()
if '--nes' in sys.argv:
    hdr = bytes([0x4E, 0x45, 0x53, 0x1A, 0x00, 0x00, 0x00, 0x0B, 0x01, 0x01, 0, 0, 0, 0x08, 0, 0])
    open(os.path.join(B, 'vgpocket.nes'), 'wb').write(hdr + data)
if h == vg.SHA1:
    print(os.path.relpath(out, ROOT) + ': OK, matches baserom.bin (sha1 %s)' % h)
else:
    base = vg.rom(); diff = [i for i in range(min(len(base), len(data))) if base[i] != data[i]]
    print(os.path.relpath(out, ROOT) + ': MISMATCH sha1 %s, %d bytes differ, first at $%06X' % (h, len(diff), diff[0] if diff else -1))
    sys.exit(1)
