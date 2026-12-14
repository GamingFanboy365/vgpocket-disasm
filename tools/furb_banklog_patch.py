#!/usr/bin/env python3
"""Add a bank log to furb_cli (Furbtendulator for Linux): which ROM bytes each
instruction reaches at run time, through which bank mapping.

usage: furb_banklog_patch.py FURB_CLI_DIR      (the unpacked furb_cli-main folder)
then:  python3 FURB_CLI_DIR/build.py --no-gui

Adds `furb_cli ROM --banklog FILE`.  Before every instruction the CPU runs from
ROM, the patch looks at it (the emulation itself is not changed: frame hashes
stay the same) and collects, as sets, written to FILE at the end as hex text:

  R SITE TARGET      the instruction at file offset SITE reached file offset
                     TARGET: the effective address of an absolute or indexed
                     operand at $8000 or above, a JSR/JMP target, or the
                     pointer location of JMP (ind)
  M SITE B8 BA       the 8 KB banks (file offset / $2000) mapped at $8000 and
                     $A000 while SITE ran
  P LO HI TARGET     a pointer at $8000 or above was used ((zp),Y, (zp,X),
                     JMP (ind)) and pointed at file offset TARGET; LO and HI
                     say where its two bytes came from: 1 + the file offset of
                     the ROM byte they were loaded from (an immediate operand,
                     or a table read with LDA abs / abs,X / abs,Y / (zp),Y),
                     followed through register transfers, PHA/PLA and stores to
                     RAM; 0 when not known (arithmetic, or RAM no load set)

tools/banklog.py runs the games with it and turns the logs into data/banks/.
Every patch must match exactly once.
"""
import sys, os
root = sys.argv[1]

def patch(path, old, new, count=1):
    p = os.path.join(root, path)
    t = open(p, encoding='latin-1').read()
    if new in t:
        return
    n = t.count(old)
    if n != count:
        sys.exit('%s: expected %d match(es), found %d for %r' % (path, count, n, old[:60]))
    open(p, 'w', encoding='latin-1').write(t.replace(old, new))

HOOK = r'''
// ---- bank log, see tools/furb_banklog_patch.py ----
#include <unordered_set>
#include <tuple>
static bool banklog = false;
static std::string banklog_path;
struct K3 { uint32_t a, b, c; bool operator==(const K3 &o) const { return a == o.a && b == o.b && c == o.c; } };
struct K3H { size_t operator()(const K3 &k) const { return ((size_t)k.a * 0x9E3779B97F4A7C15ull) ^ ((size_t)k.b << 21) ^ k.c * 0x85EBCA6Bull; } };
static std::unordered_set<K3, K3H> bl_R, bl_M, bl_P;
static uint32_t bl_ram[0x2000], bl_tA, bl_tX, bl_tY;
// modes: 0 imp/acc, 1 imm, 2 zp, 3 zpx, 4 zpy, 5 abs, 6 abx, 7 aby, 8 izx, 9 izy, 10 ind, 11 rel
static const unsigned char bl_mode[256] = {
 0,8,0,8,2,2,2,2,0,1,0,1,5,5,5,5, 11,9,0,9,3,3,3,3,0,7,0,7,6,6,6,6,
 5,8,0,8,2,2,2,2,0,1,0,1,5,5,5,5, 11,9,0,9,3,3,3,3,0,7,0,7,6,6,6,6,
 0,8,0,8,2,2,2,2,0,1,0,1,5,5,5,5, 11,9,0,9,3,3,3,3,0,7,0,7,6,6,6,6,
 0,8,0,8,2,2,2,2,0,1,0,1,10,5,5,5, 11,9,0,9,3,3,3,3,0,7,0,7,6,6,6,6,
 1,8,1,8,2,2,2,2,0,1,0,1,5,5,5,5, 11,9,0,9,3,3,4,4,0,7,0,7,6,6,7,7,
 1,8,1,8,2,2,2,2,0,1,0,1,5,5,5,5, 11,9,0,9,3,3,4,4,0,7,0,7,6,6,7,7,
 1,8,1,8,2,2,2,2,0,1,0,1,5,5,5,5, 11,9,0,9,3,3,3,3,0,7,0,7,6,6,6,6,
 1,8,1,8,2,2,2,2,0,1,0,1,5,5,5,5, 11,9,0,9,3,3,3,3,0,7,0,7,6,6,6,6 };
static long bl_file(unsigned a) {
	CPU::CPU_RP2A03 *c = CPU::CPU[0];
	a &= 0xFFFF;
	if (a < 0x8000 || !c->PRGPointer[a >> 12]) return -1;
	const unsigned char *base = &NES::PRG_ROM[0][0];
	long o = (c->PRGPointer[a >> 12] + (a & 0xFFF)) - base;
	if (o < 0 || (unsigned long)o >= (unsigned long)RI.PRGROMSize) return -1;
	return o;
}
static unsigned bl_read(unsigned a) {
	CPU::CPU_RP2A03 *c = CPU::CPU[0];
	a &= 0xFFFF;
	if (a < 0x2000) return c->RAM[a & c->RAMMask];
	long f = bl_file(a);
	return f < 0 ? 0 : (&NES::PRG_ROM[0][0])[f];
}
static uint32_t bl_tagof(unsigned a) {
	a &= 0xFFFF;
	if (a < 0x2000) return bl_ram[a];
	long f = bl_file(a);
	return f < 0 ? 0 : (uint32_t)f + 1;
}
static void bl_settag(unsigned a, uint32_t t) { a &= 0xFFFF; if (a < 0x2000) bl_ram[a] = t; }
static void bank_hook() {
	CPU::CPU_RP2A03 *c = CPU::CPU[0];
	unsigned pc = c->rPC.Full;
	long site = bl_file(pc);
	if (site < 0) { bl_tA = bl_tX = bl_tY = 0; return; }
	long b8 = bl_file(0x8000), bA = bl_file(0xA000);
	bl_M.insert(K3{(uint32_t)site, (uint32_t)(b8 < 0 ? 0xFFFF : b8 >> 13), (uint32_t)(bA < 0 ? 0xFFFF : bA >> 13)});
	unsigned op = bl_read(pc), o1 = bl_read(pc + 1), o2 = bl_read(pc + 2);
	unsigned w = o1 | o2 << 8, mode = bl_mode[op], eff = 0; bool mem = true;
	unsigned X = c->X, Y = c->Y;
	switch (mode) {
	case 2: eff = o1; break;
	case 3: eff = (o1 + X) & 0xFF; break;
	case 4: eff = (o1 + Y) & 0xFF; break;
	case 5: eff = w; break;
	case 6: eff = (w + X) & 0xFFFF; break;
	case 7: eff = (w + Y) & 0xFFFF; break;
	case 8: { unsigned p = (o1 + X) & 0xFF; unsigned v = c->RAM[p] | c->RAM[(p + 1) & 0xFF] << 8;
		if (v >= 0x8000) { long t = bl_file(v); if (t >= 0) bl_P.insert(K3{bl_ram[p], bl_ram[(p + 1) & 0xFF], (uint32_t)t}); }
		eff = v; break; }
	case 9: { unsigned v = c->RAM[o1] | c->RAM[(o1 + 1) & 0xFF] << 8;
		if (v >= 0x8000) { long t = bl_file(v); if (t >= 0) bl_P.insert(K3{bl_ram[o1], bl_ram[(o1 + 1) & 0xFF], (uint32_t)t}); }
		eff = (v + Y) & 0xFFFF; break; }
	case 10: { unsigned v = bl_read(w) | bl_read((w & 0xFF00) | ((w + 1) & 0xFF)) << 8;
		if (v >= 0x8000) { long t = bl_file(v); if (t >= 0) bl_P.insert(K3{bl_tagof(w), bl_tagof((w & 0xFF00) | ((w + 1) & 0xFF)), (uint32_t)t}); }
		eff = w; break; }
	default: mem = false;
	}
	if (op == 0x20) { eff = w; mem = true; }
	if (mem && eff >= 0x8000 && mode >= 5) {
		long t = bl_file(eff);
		if (t >= 0) bl_R.insert(K3{(uint32_t)site, (uint32_t)t, 0});
	}
	if (op == 0x20) {	// JSR: pushes the return address
		bl_settag(0x100 + c->SP, 0); bl_settag(0x100 + ((c->SP - 1) & 0xFF), 0);
		return;
	}
	uint32_t src = mode == 1 ? (uint32_t)site + 2 : (mem ? bl_tagof(eff) : 0);
	switch (op) {
	case 0xA9: case 0xA5: case 0xB5: case 0xAD: case 0xBD: case 0xB9: case 0xA1: case 0xB1: bl_tA = src; break;
	case 0xA2: case 0xA6: case 0xB6: case 0xAE: case 0xBE: bl_tX = src; break;
	case 0xA0: case 0xA4: case 0xB4: case 0xAC: case 0xBC: bl_tY = src; break;
	case 0x85: case 0x95: case 0x8D: case 0x9D: case 0x99: case 0x81: case 0x91: bl_settag(eff, bl_tA); break;
	case 0x86: case 0x96: case 0x8E: bl_settag(eff, bl_tX); break;
	case 0x84: case 0x94: case 0x8C: bl_settag(eff, bl_tY); break;
	case 0xAA: bl_tX = bl_tA; break;
	case 0xA8: bl_tY = bl_tA; break;
	case 0x8A: bl_tA = bl_tX; break;
	case 0x98: bl_tA = bl_tY; break;
	case 0x48: bl_settag(0x100 + c->SP, bl_tA); break;
	case 0x68: bl_tA = bl_tagof(0x100 + ((c->SP + 1) & 0xFF)); break;
	case 0xBA: bl_tX = 0; break;
	case 0xE8: case 0xCA: bl_tX = 0; break;
	case 0xC8: case 0x88: bl_tY = 0; break;
	// compares, branches, flags, BIT, NOP, PHP, TXS, stack-neutral: no change
	case 0xC9: case 0xC5: case 0xD5: case 0xCD: case 0xDD: case 0xD9: case 0xC1: case 0xD1:
	case 0xE0: case 0xE4: case 0xEC: case 0xC0: case 0xC4: case 0xCC: case 0x24: case 0x2C:
	case 0x10: case 0x30: case 0x50: case 0x70: case 0x90: case 0xB0: case 0xD0: case 0xF0:
	case 0x18: case 0x38: case 0x58: case 0x78: case 0xB8: case 0xD8: case 0xF8: case 0xEA:
	case 0x08: case 0x28: case 0x9A: case 0x4C: case 0x6C: case 0x60: case 0x40: break;
	// read-modify-write memory
	case 0x06: case 0x16: case 0x0E: case 0x1E: case 0x26: case 0x36: case 0x2E: case 0x3E:
	case 0x46: case 0x56: case 0x4E: case 0x5E: case 0x66: case 0x76: case 0x6E: case 0x7E:
	case 0xE6: case 0xF6: case 0xEE: case 0xFE: case 0xC6: case 0xD6: case 0xCE: case 0xDE:
		bl_settag(eff, 0); break;
	default: bl_tA = 0;	// ADC SBC AND ORA EOR, shifts of A, unofficial opcodes
		if (bl_mode[op] && (op & 3) == 3) { bl_tX = bl_tY = 0; if (mem) bl_settag(eff, 0); }
	}
}
static void bank_write() {
	FILE *f = fopen(banklog_path.c_str(), "w");
	if (!f) return;
	for (auto &k : bl_R) fprintf(f, "R %X %X\n", k.a, k.b);
	for (auto &k : bl_M) fprintf(f, "M %X %X %X\n", k.a, k.b, k.c);
	for (auto &k : bl_P) fprintf(f, "P %X %X %X\n", k.a, k.b, k.c);
	fclose(f);
}
'''

patch('furb_cli.cpp', '// ============================================================== main\n',
      HOOK + '// ============================================================== main\n')
patch('furb_cli.cpp', 'else if (a == "--cdl") cdl_path = next();',
      'else if (a == "--cdl") cdl_path = next();\n\t\telse if (a == "--banklog") { banklog_path = next(); banklog = true; }')
patch('furb_cli.cpp', 'CPU::CPU[0]->ExecOp();', '{ if (banklog) bank_hook(); CPU::CPU[0]->ExecOp(); }', count=2)
patch('furb_cli.cpp', '\tif (trace) fclose(trace);\n', '\tif (trace) fclose(trace);\n\tif (banklog) bank_write();\n')
print('patched', os.path.join(root, 'furb_cli.cpp'))
