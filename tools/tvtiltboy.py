#!/usr/bin/env python3
"""Build a standalone TV TILT BOY ROM from the VG Pocket's shared engine.

usage: python3 tools/tvtiltboy.py [--rom baserom.bin] [--out build/tvtiltboy.nes]
                                  [--select N] [--no-return] [--titles]

The shared engine (module engine10, file $020000-$03FFFF) still holds the
screens of an earlier front end that nothing in the VG Pocket loads: stage 2 is
a menu headed TV TILT BOY listing the engine's ten sub-games, and bank $11 keeps
the menu's arrow (object type 10, $AB81) and control marker (type 11, $AC5C).
The code that loaded the screen, created the two objects and started the chosen
game is missing.  This script copies the engine out of baserom.bin, adds that
missing glue (155 new bytes, 184 with --titles, in the $00 fill at the end of
the fixed bank $1E, from $DF48) and writes an iNES mapper-4 (MMC3) ROM:

  PRG-ROM 128 KB = file $020000-$03FFFF (engine banks $10-$1F as MMC3 banks 0-15)
  CHR-ROM 128 KB = file $000000-$01FFFF (on the VG Pocket the engine runs with
                   $2018 = $201A = $4100 = 0, so its MMC3 CHR bank numbers
                   are 1 KB banks counted from file offset 0; all ten
                   sub-games and the stage 0-2 screens use banks below $80)

The engine talks to the hardware only through MMC3-style ports ($8000/$8001
banks, $A000 mirroring, $C000-$E001 scanline IRQ), standard APU registers and
the serial pads, and uses plain 2bpp tiles, so it runs on an ordinary MMC3
cartridge layout.  Its few VT-only accesses (power button $412C, power-off
$411C, the power/idle bytes at $0FF0-$0FFF, which a 2 KB NES RAM mirrors to
$07F0-$07FF, unused by the engine) do nothing there.

Changes to the engine (all other bytes are the original ROM):
  * RunStateMachine's jump table ($C1CE): entry 0 (boot) -> MenuBoot, entry 1
    (an RTS stub never used) -> MenuRun, entry 3 (start or restart a sub-game)
    -> MenuInit, so a game that ends (game over, or the screen after the last
    stage, which on the VG Pocket restarts the game) comes back to the menu.  With --no-return
    entry 3 is left alone and a game restarts itself as on the VG Pocket.
    With --titles, entry 2 (another unused RTS stub) -> TitleRun.
  * new code and two object records from $DF48 (bank $1E), see new_code() or --list.

The output goes to build/ (ignored by git); never into a tracked file.
"""
import argparse, hashlib, os, sys

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(HERE)
SHA1 = 'c59dab0e43d364f59eb3a138abb585bc54e5d674'

ENGINE_LO, ENGINE_HI = 0x020000, 0x040000      # module engine10
CHR_LO, CHR_HI = 0x000000, 0x020000            # 1 KB CHR banks $00-$7F
FIXED_1E = 0x03C000                            # bank $1E, CPU $C000-$DFFF

# engine routines and RAM used by the new code (src/engine10, data/ram/engine10.txt)
SYM = dict(
    StateTable=0xC1CE,            # RunStateMachine: JumpTableA words, MajorState >> 4
    StateMajor3=0xC1FA,           # starts sub-game ($90 & 15): StateMajor4 next frame
    SubGameTitleStage=0xC254,     # 10 bytes $00,$01,$FF x8, read by nothing in the ROM
    ClearGameRAM=0xC2FF,          # clears $91-$EF and $0400-$06FF, keeps $90
    LoadStage=0xC35C,             # stage $4E: nametables, CHR banks, palettes
    SetStateMajor=0xE1B5,
    RestartIrqTimer=0xE4A1,
    ClearAllObjects=0xEA61,
    SpawnObjectSlots1to5=0xEA95,  # InitObject copies the 16-byte record at ($04)
    DefaultNMIHook=0xF6C2,
    DefaultIRQHook=0xF738,
    PpuCtrlCopy=0x18, PpuMaskCopy=0x19, MirroringValue=0x1E, IrqLatchValue=0x1F,
    PadPressed1=0x32, IrqHookPtr=0x38, NmiHookPtr=0x3A, IrqEnableIndex=0x45,
    StageNumber=0x4E, StageStartNametable=0x51, StageStartScrollY=0x54, StageStartScrollX=0x55,
    MapSpeedY=0x7A, MapSpeedX=0x7B, CameraY=0x88, CameraX=0x8A, SubGameNumber=0x90,
    SndRequest=0x07CD, IdleLimit=0x0FF6,
)
# bytes the new code relies on, checked before patching (bank $1E/$1F CPU address: bytes)
EXPECT = {
    0xC1CE: 'dcc1f8c1f9c1fac186c2fdc2fec2',   # state table: StateMajor0-6
    0xC1F8: '6060',                           # StateMajor1, StateMajor2: RTS
    0xC1FA: 'a9a085',                         # StateMajor3
    0xC254: '0001ffffffffffffffff',
    0xC2FF: 'a59048', 0xC35C: 'a90085', 0xE1B5: '852d',
    0xE4A1: 'a645', 0xEA61: 'a200', 0xEA95: 'a901', 0xF6C2: 'ad0220', 0xF738: 'a016',
}
CODE_AT = 0xDF48                              # $00 fill after the last routine (RTS at $DF45)


# ---- a tiny 6502 assembler (official opcodes; enough for the code below) ----
sys.path.insert(0, HERE)
import m6502
_OPC = {(mn, mode): op for op, (mn, mode) in m6502.OPS.items()}


def assemble(src, org, sym):
    """src: list of lines 'label:' / 'MN operand' / '.byte ..' / '.word ..'. Two passes."""
    def parse(line):
        line = line.split(';')[0].strip()
        if not line:
            return None
        if line.endswith(':'):
            return ('label', line[:-1])
        parts = line.split(None, 1)
        return (parts[0], parts[1].strip() if len(parts) > 1 else '')

    def val(expr, labels, final):
        expr = expr.strip()
        lo = hi = False
        if expr.startswith('<'): lo, expr = True, expr[1:]
        elif expr.startswith('>'): hi, expr = True, expr[1:]
        total = 0
        for term in expr.replace('-', '+-').split('+'):
            term = term.strip()
            if not term:
                continue
            neg = term.startswith('-')
            term = term.lstrip('-').strip()
            if term.startswith('$'): v = int(term[1:], 16)
            elif term[0].isdigit(): v = int(term)
            elif term in labels: v = labels[term]
            elif term in sym: v = sym[term]
            elif not final: v = 0xFFFF           # forward reference: assume absolute
            else: raise SystemExit('undefined symbol ' + term)
            total += -v if neg else v
        if lo: return total & 0xFF
        if hi: return (total >> 8) & 0xFF
        return total

    def mode_of(mn, opnd, labels, final):
        if mn in ('BEQ', 'BNE', 'BPL', 'BMI', 'BCC', 'BCS', 'BVC', 'BVS'):
            return 'rel', val(opnd, labels, final)
        if opnd == '':
            return ('imp' if (mn, 'imp') in _OPC else 'acc'), None
        if opnd.startswith('#'):
            return 'imm', val(opnd[1:], labels, final) & 0xFF
        idx = None
        if opnd.upper().endswith(',X'): idx, opnd = 'x', opnd[:-2]
        elif opnd.upper().endswith(',Y'): idx, opnd = 'y', opnd[:-2]
        v = val(opnd, labels, final)
        if v < 0x100 and (mn, 'zp' + (idx or '')) in _OPC:
            return 'zp' + (idx or ''), v
        return {'x': 'abx', 'y': 'aby', None: 'abs'}[idx], v

    labels = {}
    for final in (False, True):
        pc, out, listing = org, bytearray(), []
        for line in src:
            p = parse(line)
            if p is None:
                continue
            if p[0] == 'label':
                labels[p[1]] = pc
                continue
            mn, opnd = p
            if mn == '.byte':
                bs = [val(x, labels, final) & 0xFF for x in opnd.split(',')]
            elif mn == '.word':
                bs = []
                for x in opnd.split(','):
                    w = val(x, labels, final); bs += [w & 0xFF, w >> 8 & 0xFF]
            else:
                mode, v = mode_of(mn, opnd, labels, final)
                op = _OPC[(mn, mode)]
                if mode == 'rel':
                    d = v - (pc + 2)
                    if final and not -128 <= d <= 127:
                        raise SystemExit('branch out of range: ' + line)
                    bs = [op, d & 0xFF]
                elif m6502.SIZE[mode] == 1: bs = [op]
                elif m6502.SIZE[mode] == 2: bs = [op, v & 0xFF]
                else: bs = [op, v & 0xFF, v >> 8 & 0xFF]
            listing.append((pc, bytes(bs), line.strip()))
            out += bytes(bs); pc += len(bs)
    return bytes(out), labels, listing


def new_code(select, titles):
    """The glue the TV TILT BOY menu needs.  Everything it calls is original engine code."""
    src = ("""
; RunStateMachine entry 0 (MajorState $0x, the first frame after reset)
MenuBoot:
    LDA #{select}
    STA SubGameNumber          ; sub-game 0-9 under the arrow; bit 4 = control box
    LDA #$FF                   ; idle power-off timer limit: as far away as it goes
    STA IdleLimit              ; (the VG Pocket menu leaves $2A30 here)
    STA IdleLimit+1
; RunStateMachine entry 3 (MajorState $3x): a sub-game asks to start again (game
; over, last stage done); the TV TILT BOY menu comes back instead
MenuInit:
    LDA #$A0                   ; as StateMajor3: NMI on, 8x16 sprites
    STA PpuCtrlCopy
    AND #$7F
    STA $2000                  ; NMI off while the hooks change
    LDA PpuMaskCopy
    ORA #$1E
    STA PpuMaskCopy
    LDA #$00
    STA IrqEnableIndex         ; scanline IRQ off (Motor Rally, Air War and Aero Engine use it)
    LDA #$FF
    STA IrqLatchValue
    JSR RestartIrqTimer
    LDA #<DefaultNMIHook
    STA NmiHookPtr
    LDA #>DefaultNMIHook
    STA NmiHookPtr+1
    LDA #<DefaultIRQHook
    STA IrqHookPtr
    LDA #>DefaultIRQHook
    STA IrqHookPtr+1
    JSR ClearGameRAM
    JSR ClearAllObjects
    LDA #$FE                   ; stop the music
    STA SndRequest
    LDX #$00
    STX MirroringValue
    STX StageStartNametable
    STX StageStartScrollY
    STX StageStartScrollX
    STX CameraY                ; the objects are placed in screen coordinates
    STX CameraY+1
    STX CameraX
    STX CameraX+1
    LDA #$02                   ; stage 2: the TV TILT BOY screen
    STA StageNumber
    JSR LoadStage
    LDA #<ArrowRecord          ; object type 10 of bank $11: the arrow
    STA $04
    LDA #>ArrowRecord
    STA $05
    JSR SpawnObjectSlots1to5
    LDA #<MarkerRecord         ; object type 11 of bank $11: the control-box marker
    STA $04
    JSR SpawnObjectSlots1to5
    LDA #$10                   ; MajorState $10: MenuRun every frame
    JMP SetStateMajor
; RunStateMachine entry 1 (MajorState $1x): the arrow and marker objects move
; themselves; Start starts the sub-game under the arrow
MenuRun:
    LDA PadPressed1
    AND #$10
    BEQ MenuRunDone
""" + ("""
    LDA SubGameNumber          ; --titles: sub-games with a title stage show it first
    AND #$0F
    TAY
    LDA SubGameTitleStage,Y
    BMI StartGame
    STA StageNumber
    JSR ClearAllObjects
    JSR LoadStage
    LDA #$20                   ; MajorState $20: TitleRun
    JMP SetStateMajor
; RunStateMachine entry 2 (MajorState $2x): title screen until Start
TitleRun:
    LDA PadPressed1
    AND #$10
    BEQ MenuRunDone
""" if titles else "") + """
StartGame:
    JMP StateMajor3            ; the engine's own start of sub-game $90 & 15
MenuRunDone:
    RTS
; 16-byte object records for InitObject: type, action, anim set, angle, Y, X,
; hit class ($80: load the frame's CHR banks and palette), flags, health,
; damage, handler bank (1 = bank $11), frame bank (0 = bank $10), attributes, 0
ArrowRecord:
    .byte $0A,$00,$00,$00, $00,$00,$00,$00, $80,$00,$FF,$00, $01,$00,$04,$00
MarkerRecord:
    .byte $0B,$00,$00,$00, $00,$00,$00,$00, $80,$00,$FF,$00, $01,$00,$04,$00
""").replace('{select}', '$%02X' % select)
    code, labels, listing = assemble(src.split('\n'), CODE_AT, SYM)
    if labels['MarkerRecord'] >> 8 != labels['ArrowRecord'] >> 8:
        raise SystemExit('object records cross a page (MarkerRecord reuses the high byte)')
    return code, labels, listing


def build(rom, select=0, ret=True, titles=False):
    def cpu(a):                     # CPU address in the fixed banks -> engine offset
        return a - 0xC000 + FIXED_1E - ENGINE_LO
    prg = bytearray(rom[ENGINE_LO:ENGINE_HI])
    for a, hx in EXPECT.items():
        if hx and a >= 0xC000 and prg[cpu(a):cpu(a) + len(hx) // 2].hex() != hx:
            raise SystemExit('unexpected bytes at $%04X' % a)
    code, labels, listing = new_code(select, titles)
    end = cpu(CODE_AT) + len(code)
    if end > cpu(0xE000) or any(prg[cpu(CODE_AT):end]):
        raise SystemExit('new code does not fit in the $00 fill of bank $1E')
    prg[cpu(CODE_AT):end] = code
    t = cpu(SYM['StateTable'])

    def word(i, a): prg[t + 2 * i:t + 2 * i + 2] = bytes([a & 0xFF, a >> 8])
    word(0, labels['MenuBoot'])
    word(1, labels['MenuRun'])
    if titles: word(2, labels['TitleRun'])
    if ret: word(3, labels['MenuInit'])
    chr_ = rom[CHR_LO:CHR_HI]
    # iNES: 8 x 16 KB PRG, 16 x 8 KB CHR, mapper 4 (low nibble 4 in byte 6 high nibble)
    hdr = bytes([0x4E, 0x45, 0x53, 0x1A, len(prg) // 0x4000, len(chr_) // 0x2000, 0x40, 0x00]) + bytes(8)
    return hdr + bytes(prg) + chr_, labels, listing


def main():
    ap = argparse.ArgumentParser(description=__doc__.split('\n')[0])
    ap.add_argument('--rom', default=os.path.join(ROOT, 'baserom.bin'))
    ap.add_argument('--out', default=os.path.join(ROOT, 'build', 'tvtiltboy.nes'))
    ap.add_argument('--select', type=int, default=0, choices=range(10),
                    help='sub-game under the arrow at power-on (0-9, default 0)')
    ap.add_argument('--no-return', action='store_true',
                    help='leave the engine\'s restart alone: a finished game starts again instead of returning to the menu')
    ap.add_argument('--titles', action='store_true',
                    help='show stage 0 (FAST RUNNER) before sub-game 0 and stage 1 (Rally RACER) before sub-game 1, '
                         'as the unused table at $C254 suggests (an inference)')
    ap.add_argument('--list', action='store_true', help='print the new code')
    a = ap.parse_args()
    rom = open(a.rom, 'rb').read()
    if len(rom) == 0x400010 and rom[:4] == b'NES\x1a':
        rom = rom[16:]
    if hashlib.sha1(rom).hexdigest() != SHA1:
        sys.exit('%s: not the VG Pocket 50-in-1 ROM this tool knows (SHA-1 %s expected)' % (a.rom, SHA1))
    out, labels, listing = build(rom, a.select, not a.no_return, a.titles)
    if a.list:
        for pc, bs, text in listing:
            print('%04X  %-9s %s' % (pc, bs.hex(' '), text))
    root = os.path.realpath(ROOT)
    path = os.path.realpath(a.out)
    if path.startswith(root + os.sep) and not path.startswith(os.path.join(root, 'build') + os.sep):
        sys.exit('write the ROM under build/ (or outside the repository), not into tracked files')
    os.makedirs(os.path.dirname(path), exist_ok=True)
    open(path, 'wb').write(out)
    n = sum(len(b) for _, b, _ in listing)
    print('%s: %d bytes (iNES mapper 4, PRG 128 KB + CHR 128 KB), new code %d bytes at $%04X-$%04X of bank $1E'
          % (a.out, len(out), n, CODE_AT, CODE_AT + n - 1))


if __name__ == '__main__':
    main()
