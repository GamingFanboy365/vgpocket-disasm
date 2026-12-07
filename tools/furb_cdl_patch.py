#!/usr/bin/env python3
"""Add a code/data logger (CDL) to furb_cli (Furbtendulator for Linux).

usage: furb_cdl_patch.py FURB_CLI_DIR      (the unpacked furb_cli-main folder)
then:  python3 FURB_CLI_DIR/build.py --no-gui

Adds `furb_cli ROM --cdl FILE`: FILE is created (or merged into, so several runs
accumulate) with two arrays of PRG-ROM size:
  flags[i]  bit0 opcode fetched, bit1 operand byte, bit2 read by the CPU as data,
            bit3 fetched by the PPU as pattern (CHR) data
  page[i]   1 + (CPU address >> 13) of the last opcode/operand fetch of byte i
            (0 = never executed), i.e. the 8 KiB CPU window the code runs in
Every patch must match exactly once.
"""
import sys, os
root = sys.argv[1]
S = os.path.join(root, 'Furbtendulator-src')

def patch(path, old, new, count=1):
    p = os.path.join(root, path)
    t = open(p, encoding='latin-1').read()
    if new in t:
        return
    n = t.count(old)
    if n != count:
        sys.exit('%s: expected %d match(es), found %d for %r' % (path, count, n, old[:60]))
    open(p, 'w', encoding='latin-1').write(t.replace(old, new))

HDR = '''
// ---- CDL (code/data logger) hooks, see tools/furb_cdl_patch.py ----
extern unsigned char *furb_cdl_flags, *furb_cdl_page;
extern unsigned char *furb_cdl_chrbuf[4]; extern unsigned long furb_cdl_chrbufsize;
namespace NES { extern unsigned char PRG_ROM[][0x1000]; }
extern unsigned long furb_cdl_prgsize;
static inline void furb_cdl_chr(const unsigned char *p) {
	if (!furb_cdl_flags) return;
	const unsigned char *b = &NES::PRG_ROM[0][0];
	if (p >= b && p < b + furb_cdl_prgsize) { furb_cdl_flags[p - b] |= 8; return; }
	for (int k = 0; k < 4; k++) {
		const unsigned char *c = furb_cdl_chrbuf[k];
		unsigned long bsz = furb_cdl_chrbufsize ? furb_cdl_chrbufsize : furb_cdl_prgsize >> 1;	// the announced size can arrive as 0
		if (!c || p < c || p >= c + bsz) continue;
		unsigned long s = p - c, i;
		if (k < 2) i = (s & 0xF) | ((s & ~0xFUL) << 1) | (k ? 0x10 : 0);	// chrLow / chrHigh (4bpp)
		else i = s << 1 | (k - 2);						// chrLow16 / chrHigh16
		if (i < furb_cdl_prgsize) furb_cdl_flags[i] |= 8;
		return;
	}
}
'''

# globals + DbgOut interception of the mapper's buffer announcement
patch('Furbtendulator-src/src-main/src/MapperInterface.cpp',
'void	MAPINT	DbgOut (const TCHAR *text, ...)\n{\n	TCHAR txt[1024];\n	va_list marker;\n	va_start(marker, text);\n	_vstprintf(txt, text, marker);\n	va_end(marker);\n',
'void	MAPINT	DbgOut (const TCHAR *text, ...)\n{\n	TCHAR txt[1024];\n	va_list marker;\n	va_start(marker, text);\n	_vstprintf(txt, text, marker);\n	va_end(marker);\n'
'	{ void *a, *b, *c, *d; unsigned n; if (swscanf(txt, L"CDLBUF %p %p %p %p %u", &a, &b, &c, &d, &n) == 5) { ::furb_cdl_chrbuf[0] = (unsigned char *)a; ::furb_cdl_chrbuf[1] = (unsigned char *)b; ::furb_cdl_chrbuf[2] = (unsigned char *)c; ::furb_cdl_chrbuf[3] = (unsigned char *)d; ::furb_cdl_chrbufsize = n; fprintf(stderr, "cdl: 4bpp CHR buffers registered\\n"); return; } }\n')

patch('Furbtendulator-src/src-main/src/MapperInterface.cpp', '#include "stdafx.h"\n',
      '#include "stdafx.h"\nunsigned char *furb_cdl_flags, *furb_cdl_page, *furb_cdl_chrbuf[4]; unsigned long furb_cdl_chrbufsize, furb_cdl_prgsize;\n')

# mapper announces its 4bpp CHR split buffers
patch('Furbtendulator-src/src-mappers/src/Hardware/h_OneBus.cpp',
'		for (auto& c: reg2000) c =0;\n		for (auto& c: reg4100) c =0;\n	}	\n',
'		for (auto& c: reg2000) c =0;\n		for (auto& c: reg4100) c =0;\n'
'		EMU->DbgOut((TCHAR *)_T("CDLBUF %p %p %p %p %u"), (void *)chrLow, (void *)chrHigh, (void *)chrLow16, (void *)chrHigh16, (unsigned)(CHRROMSize >>1));\n	}	\n')

# CPU data reads
patch('Furbtendulator-src/src-main/src/CPU.cpp', '#include "stdafx.h"\n', '#include "stdafx.h"\n' + HDR)
patch('Furbtendulator-src/src-main/src/CPU.cpp',
'	RunCycle();\n	LastRead =ReadHandler[Addr >>12 &0xF](which <<4 | Addr >>12 &0xF, Addr &0xFFF);\n	return Cheats::readCPUMemory(Addr, LastRead);\n',
'	RunCycle();\n	LastRead =ReadHandler[Addr >>12 &0xF](which <<4 | Addr >>12 &0xF, Addr &0xFFF);\n'
'	if (furb_cdl_flags && Addr >= 0x8000 && PRGPointer[Addr >>12]) { long o = (PRGPointer[Addr >>12] + (Addr &0xFFF)) - &NES::PRG_ROM[0][0]; if (o >= 0 && (unsigned long)o < furb_cdl_prgsize) furb_cdl_flags[o] |= 4; }\n'
'	return Cheats::readCPUMemory(Addr, LastRead);\n')

# PPU pattern fetches (OneBus PPU)
p = 'Furbtendulator-src/src-main/src/OneBus.cpp'
patch(p, '#include "stdafx.h"\n', '#include "stdafx.h"\n' + HDR)
patch(p, 'RenderData[Clockticks >>1 &3] =CHRPointer[RenderAddr >>10][RenderAddr &0x3FF |EVA];',
         'RenderData[Clockticks >>1 &3] =*(furb_cdl_chr(&CHRPointer[RenderAddr >>10][RenderAddr &0x3FF |EVA]), &CHRPointer[RenderAddr >>10][RenderAddr &0x3FF |EVA]);')
for k in (2, 3):
    patch(p, 'RenderDataHi[%d] =CHRPointer[RenderAddr >>10][RenderAddr &0x3FF |EVA];' % k,
             'RenderDataHi[%d] =*(furb_cdl_chr(&CHRPointer[RenderAddr >>10][RenderAddr &0x3FF |EVA]), &CHRPointer[RenderAddr >>10][RenderAddr &0x3FF |EVA]);' % k, count=3 if k == 2 else 3)
patch(p, 'RenderData[(Clockticks >> 1) & 3] = CHRPointer[RenderAddr >> 10][RenderAddr & 0x3FF];',
         'RenderData[(Clockticks >> 1) & 3] = *(furb_cdl_chr(&CHRPointer[RenderAddr >> 10][RenderAddr & 0x3FF]), &CHRPointer[RenderAddr >> 10][RenderAddr & 0x3FF]);')

# furb_cli: --cdl option, opcode/operand marking, load/merge/save
f = 'furb_cli.cpp'
patch(f, '		else if (a == "--trace") trace_path = next();\n',
         '		else if (a == "--trace") trace_path = next();\n		else if (a == "--cdl") cdl_path = next();\n')
patch(f, '	std::string trace_path, palette, data_dir;\n',
         '	std::string trace_path, palette, data_dir, cdl_path;\n	std::vector<unsigned char> cdl;\n')
patch(f, '		bool tracing = trace && frame >= trace_from && frame <= trace_to;\n',
'''		if (!cdl_path.empty() && cdl.empty()) {
			furb_cdl_prgsize = RI.PRGROMSize;
			cdl.assign(2 * furb_cdl_prgsize, 0);
			if (FILE *cf = fopen(cdl_path.c_str(), "rb")) { size_t got = fread(cdl.data(), 1, cdl.size(), cf); (void)got; fclose(cf); }
			furb_cdl_flags = cdl.data(); furb_cdl_page = cdl.data() + furb_cdl_prgsize;
		}
		bool tracing = trace && frame >= trace_from && frame <= trace_to;
''')
patch(f, '			if (tracing) Debugger::AddInst();\n',
'''			if (tracing) Debugger::AddInst();
			if (furb_cdl_flags) {
				static const unsigned char len[256] = {
					1,2,1,1,1,2,2,1,1,2,1,1,1,3,3,1, 2,2,1,1,1,2,2,1,1,3,1,1,1,3,3,1,
					3,2,1,1,2,2,2,1,1,2,1,1,3,3,3,1, 2,2,1,1,1,2,2,1,1,3,1,1,1,3,3,1,
					1,2,1,1,1,2,2,1,1,2,1,1,3,3,3,1, 2,2,1,1,1,2,2,1,1,3,1,1,1,3,3,1,
					1,2,1,1,1,2,2,1,1,2,1,1,3,3,3,1, 2,2,1,1,1,2,2,1,1,3,1,1,1,3,3,1,
					1,2,1,1,2,2,2,1,1,1,1,1,3,3,3,1, 2,2,1,1,2,2,2,1,1,3,1,1,1,3,1,1,
					2,2,2,1,2,2,2,1,1,2,1,1,3,3,3,1, 2,2,1,1,2,2,2,1,1,3,1,1,3,3,3,1,
					2,2,1,1,2,2,2,1,1,2,1,1,3,3,3,1, 2,2,1,1,1,2,2,1,1,3,1,1,1,3,3,1,
					2,2,1,1,2,2,2,1,1,2,1,1,3,3,3,1, 2,2,1,1,1,2,2,1,1,3,1,1,1,3,3,1 };
				CPU::CPU_RP2A03 *c = CPU::CPU[0];
				unsigned pc = c->PC & 0xFFFF;
				if (pc >= 0x8000 && c->PRGPointer[pc >> 12]) {
					const unsigned char *base = &NES::PRG_ROM[0][0];
					long o = (c->PRGPointer[pc >> 12] + (pc & 0xFFF)) - base;
					if (o >= 0 && (unsigned long)o < furb_cdl_prgsize) {
						int n = len[*(c->PRGPointer[pc >> 12] + (pc & 0xFFF))];
						for (int k = 0; k < n; k++) {
							unsigned a = (pc + k) & 0xFFFF;
							if (a < 0x8000 || !c->PRGPointer[a >> 12]) break;
							long q = (c->PRGPointer[a >> 12] + (a & 0xFFF)) - base;
							if (q < 0 || (unsigned long)q >= furb_cdl_prgsize) break;
							furb_cdl_flags[q] |= k ? 2 : 1;
							furb_cdl_page[q] = 1 + (a >> 13);
						}
					}
				}
			}
''')
patch(f, '	if (trace) fclose(trace);\n',
'''	if (trace) fclose(trace);
	if (!cdl.empty()) {
		FILE *cf = fopen(cdl_path.c_str(), "wb");
		if (!cf) die("cannot write " + cdl_path);
		fwrite(cdl.data(), 1, cdl.size(), cf); fclose(cf);
		furb_cdl_flags = NULL;
	}
''')
t = open(os.path.join(root, f)).read()
if 'extern unsigned char *furb_cdl_flags' not in t:
    i = t.index('\nint main') if '\nint main' in t else t.index('int main')
    t = t[:i] + '\nextern unsigned char *furb_cdl_flags, *furb_cdl_page; extern unsigned long furb_cdl_prgsize;\n' + t[i:]
    open(os.path.join(root, f), 'w').write(t)
print('patched')
