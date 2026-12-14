"""Hand-written knowledge used by tools/disasm.py: names, comments, signatures.

Most games are built on the same JungleTac kernel (fixed bank $C000-$FFFF).
Its routines sit at different addresses in each game, so they are found by
signature: the instruction sequence starting at the routine, with absolute
operands >= $8000 wildcarded.  The reference copies are in Sub Hunter (game 49,
module g49_sub_hunter, file $3F0000), the first kernel that was read by hand.
"""
import os, re

def slug(s):
    return re.sub(r'[^a-z0-9]+', '_', s.lower()).strip('_')

def register_names(path):
    regs = {}
    for line in open(path):
        m = re.match(r'\s*([A-Z0-9_]+)\s*=\s*\$([0-9A-Fa-f]{4})', line)
        if m:
            a = int(m.group(2), 16)
            regs.setdefault(a, m.group(1))
    return regs

# ---------------------------------------------------------------- kernel
REF_BASE = 0x3FC000 - 0xC000            # Sub Hunter fixed banks: file = REF_BASE + cpu
KERNEL = {
    # Names in CamelCase-with-Fun follow JungleTac's own kernel source, a copy of
    # which survives in unused ROM space (docs/unused.md, "Leftover files").
    0xF862: 'ProMain',              # RESET
    0xF878: 'WaitHBL',
    0xF887: 'InitC3Chip',
    0xF88C: 'ClearPalette',
    0xF8A0: 'ClearPPUBuffer',
    0xF8BB: 'ClearCPUBuffer',
    0xF8E5: 'InitAudio',
    0xF8EA: 'SetVect',
    0xF902: 'EnableNMIInit',
    0xF907: 'DarkSceneInit',
    0xF90D: 'PM_L0',                # main loop
    0xC15D: 'LoadStage',            # stage number in $52 -> 12-byte stage record -> $4A-$51/$53-$57, CHR and palette set-up
    0xC300: 'DrawStageNametables',  # $4A & 3 picks which nametables get a screen (DrawNametable)
    0xC36D: 'DrawNametable',        # screen ($4E/$4F + $17) from ROM to PPU address ($01/$00), 1 KB
    0xF494: 'DrawObjects',          # objects 0-15: screen position = world position - camera ($8C-$8F), DrawObject
    0xF508: 'DrawObject',
    0xF571: 'SetObjectChrBanks',    # frame record word 0 -> sprite CHR bank registers (ChrBank1000...)
    0xF5DD: 'SetObjectPalettes',
    0xF695: 'DrawObjectSprites',    # the frame record's sprite entries + position $0C06/$0C08 -> OAMBuffer from $38    # frame record palette pointers -> PaletteBuffer from $10           # object X: frame $08B0,X -> frame record from the table at $9000
    0xE028: 'RandomNext',           # $40 = $40 * 21 + 1
    0xE039: 'CopyMemory',           # copy ($06/$07) bytes from ($04) to ($02)
    0xE06D: 'FillMemory',           # fill ($06/$07) bytes at ($02) with $00
    0xE3D0: 'ClearPaletteBuffer',   # FillMemory: $40 bytes of $0E at $0400
    0xE094: 'WaitNMI',
    0xE09B: 'WaitVBlankStart',
    0xE0A6: 'WaitVBlankEnd',
    0xE0B1: 'UploadPalette',        # DMA RAM $0400 -> PPU $3F00 via $4034/$4014
    0xE0CF: 'UploadPaletteAlt',
    0xE0FD: 'FlushVramQueue',       # VRAM update list at $0300, read pointer $2C, write pointer $2D
    0xE149: 'JumpTableA',           # jsr JumpTableA / .word handlers...: dispatch on A
    0xE15E: 'SetStateMajor',
    0xE165: 'NextStateMajor',
    0xE173: 'IncStateMajor',
    0xE17A: 'SetStateMinor',
    0xE17D: 'NextStateMinor',
    0xE187: 'IncStateMinor',
    0xE18A: 'MapRom8000',           # $4107 = Addr8000Bank >> 1
    0xE191: 'MapRomA000',           # $4108 = AddrA000Bank >> 1
    0xE198: 'WriteChrBanks',        # $2012-$2017 from $41-$46
    0xE1B7: 'BiosKeyFun',
    0xE1BB: 'ReadPadsTwice',
    0xE1D7: 'UpdatePadEdges',       # pad X: PadPressed = new & ~PadHeld, PadHeld = new
    0xE1E6: 'ClearPads',        # read twice and compare (DPCM-safe): $34/$35 new presses, $36/$37 held
    0xE1F1: 'ReadPadsRaw',
    0xE21C: 'NmiVramBurst',
    0xE93B: 'EVTCVTFun',
    0xEA05: 'EVTRunFun',
    0xEA50: 'EVTActFun',
    0xEAB4: 'EVTPosiFun',
    0xEA13: 'ClearObject',          # object X: free the slot ($0800,X = $FF) and zero its state
    0xEACB: 'MoveObjectY',          # unless $08C0,X bit 4: speed $0910-$0930 += acceleration $0B40-$0B60, Y += speed
    0xEB88: 'MoveObjectX',          # unless $08C0,X bit 3: speed $0940-$0960 += acceleration $0B70-$0B90, X += speed
    0xEC64: 'StopObjectY',
    0xEC70: 'StopObjectX',
    0xECA0: 'SetObjectSpeed',       # Y and X speed of object X from ($04),Y
    0xECD1: 'ClearAllObjects',      # ClearObject for all 16 slots, ClrACTFun, hide all sprites
    0xED52: 'SpawnObject',          # first free slot in $06..$07-1, InitObject; carry set if one was found
    0xED6D: 'InitObject',           # object X from the record at ($04)
    0xF6E9: 'ClrACTFun',            # hide all 64 sprites in the OAM buffer
    0xF946: 'AllEVTCVTFun',
    0xF960: 'AllEVTPosiFun',
    0xF972: 'PlayerRunFun',
    0xF98C: 'AllEVTRunFun',
    0xF9A6: 'AllEVTActFun',
    0xF9BE: 'AllEVTDispFun',
    0xF9E0: 'NMI',
    0xFA03: 'JmpNMIFunPtr',         # jmp (NMIFunPtr)
    0xFA07: 'NMIAPPFun',            # default NMI hook: OAM DMA, scroll, VT registers
    0xFA80: 'IRQ',
    0xFAC3: 'ReturnToMenu',         # copy a stub to $0100, reset banks to the boot menu, jmp ($FFFC)
}
# A second build of the kernel (Rainbows, game 48, fixed banks at file $3EC000)
# differs in a few routines (JumpTableA keeps its pointer in $10/$11), so
# those are matched against this reference as well.
REF2_BASE = 0x3EC000 - 0xC000
KERNEL2 = {
    0xE149: 'JumpTableA',
    0xE18A: 'MapRom8000',
    0xE190: 'MapRomA000',
    0xE4EF: 'ScreenOn',
    0xE7D4: 'DrawStageNametables',
    0xF975: 'DrawSpriteRecord',     # sprite record at ($04): entries + position $A9/$AB -> OAMBuffer from $38
    0xFA8B: 'DrawSpriteByIndex',    # A = record number in the table at $8001, then DrawSpriteRecord
    0xFAA7: 'LoadPaletteBlocks',    # LoadPaletteBlock0-3
    0xFAB4: 'LoadPaletteBlock0',
    0xFABC: 'LoadPaletteBlock1',
    0xFAC4: 'LoadPaletteBlock2',
    0xFACC: 'LoadPaletteBlock3',
    0xFAD4: 'CopyPaletteBlock',     # 16 bytes from ($04)+Y to PaletteBuffer $10/$30/$50/$70 + X
    0xE841: 'DrawNametable',             # PPUMASK shadow |= $1E (show background and sprites)
    0xE520: 'EndFrame',             # stir RandomNext, clear NMIFlag bit 7, WaitNMI, set bit 7 again
}
# Further reference copies in other games: (fixed-bank file offset, CPU address, name)
KERNEL_MORE = [
    (0x31C000, 0xE4F6, 'ScreenOff'),        # Drop and Stock: ClearPaletteBuffer, hide background and sprites
    (0x31C000, 0xE502, 'SetSprites8x16'),   # PPUCTRL shadow bit 5
    (0x3CC000, 0xED0D, 'SpawnObjectSlot0'), # Surfs Up: SpawnObject in slot 0 only
    (0x3CC000, 0xED19, 'SpawnObjectSlots1to13'),
    (0x2EC000, 0xE509, 'SetSprites8x8'),    # Go Bang
    (0x3AC000, 0xC4C4, 'RunStateMachine'),  # Sea Destroyer: stir RandomNext, dispatch on the high nibble of StateMajor
    (0x33C000, 0xD908, 'RunStateMachine'),  # Dragon's Tail variant
    (0x3CC000, 0xF992, 'AllEVTRunFunFrom1'),# Surfs Up: EVTRunFun for active objects 1-15
    (0x3EC000, 0xE496, 'DrawSpriteAt'),     # Rainbows: A = record, X/Y = position, DrawSpriteByIndex
    (0x3EC000, 0xE4A8, 'LoadStageNumber'),  # A = stage: $52 = A, LoadStage, keep the $8000 bank
    # Fungi: second kernel build
    (0x05C000, 0xE1B5, 'BiosKeyFun'),        # read pads; one-player games OR pad 2 into pad 1
    (0x05C000, 0xE98D, 'QueueScreenBlock'),  # $06 x $07 tiles of the stage screen at ($04) -> VRAM queue at PPU ($02)
    (0x05C000, 0xEA3D, 'CopyScreenAttribute'),# palette bits of one tile from the stage screen's attribute bytes
    (0x05C000, 0xFA86, 'SetSpriteChrBanks'), # sprite CHR banks from the address in $00/$01; count/slot in $B7
    # Fire Fight
    (0x0FC000, 0xCA50, 'RunStateMachine'),
    (0x0FC000, 0xCDD6, 'QueueScreenBlockX2'),# QueueScreenBlock with halved offsets and doubled bank
    (0x0FC000, 0xE9A4, 'HandlePause'),       # Start toggles $3F; while paused, draw objects without running them
    (0x0FC000, 0xF68F, 'SetObjectPalettesNext'), # loop head of SetObjectPalettes
    # Quick Shot
    (0x11C000, 0xD80F, 'SilenceSquare1'),
    (0x11C000, 0xE410, 'Divide32by16'),      # $00-$03 / $04-$05 -> quotient $00-$03, remainder $06/$07
    # Leap: object collision boxes
    (0x13C000, 0xD73D, 'HitCenterOfX'),      # hitbox centre of object X: Y in $12/$13, X in $14/$15
    (0x13C000, 0xD744, 'HitCenterYOfX'),
    (0x13C000, 0xD76C, 'HitCenterXOfX'),
    (0x13C000, 0xD794, 'HitCenterOfY'),      # same for object Y: Y in $06/$07, X in $02/$03
    (0x13C000, 0xD79B, 'HitCenterYOfY'),
    (0x13C000, 0xD7C3, 'HitCenterXOfY'),
    (0x13C000, 0xD7EB, 'TestHitOverlap'),    # carry set if the two boxes overlap
    (0x13C000, 0xD84E, 'RecordHit'),         # $09E0 = partner | $40 for both; HP $09B0 -= $09C0 of the other
    (0x13C000, 0xD8B1, 'CheckPlayerHits'),   # object 0 against objects 1-11
    (0x13C000, 0xD9B0, 'ClearHitFlags'),     # clear bit 6 of $09E0 for all 16 objects
    (0x13C000, 0xE3D0, 'ClearPaletteBuffer'),# $80-byte variant
    (0x13C000, 0xF553, 'SetObjectHitbox'),   # 8 bytes from the frame record (+$0A) -> $0A60-$0A90, $0BA0-$0BD0
    (0x13C000, 0xF9F3, 'AllEVTActFunBanked'),# AllEVTActFun that maps each object's program bank first
    # Matching Diamonds
    (0x19C000, 0xE9A1, 'CopyScreenAttributeRow'),
    # Fun Moves
    (0x1FC000, 0xFAE5, 'ReturnToMenu'),      # Fun Moves: same code as Sub Hunter's $FAC3, which never ran
    # Quick Shot: the metatile map scroller.  Map position: screen / metatile /
    # nametable tile = $60/$64/$68 (row) and $61/$65/$69 (column); the camera's
    # copy is $5E-$67.  ($72) = screen pointers, $6F = map width in screens,
    # ($74) = 5-byte metatiles (4 tiles + attribute), $0100/$0120/$0140 = row,
    # column and attribute buffers.
    (0x11C000, 0xCBB6, 'DrawMapScreen'),     # 32 columns, one per frame (FlushVramQueue between)
    (0x11C000, 0xCBFE, 'BuildMapRow'),       # 16 metatiles across into $0100, then queue the attributes
    (0x11C000, 0xCCB9, 'BuildMapColumn'),    # 15 metatiles down into $0120, then queue the attributes
    (0x11C000, 0xCD54, 'MapRowOffset'),      # $02/$03 = $60 * ($6F * 2)
    (0x11C000, 0xCD65, 'MapScreenIndex'),    # $17 = index of screen ($60, $61) in ($72)
    (0x11C000, 0xCD8D, 'MapScreenIndexAddX'),
    (0x11C000, 0xCD96, 'MapMetatileOffset'), # $16 = $64 * 16 + $65
    (0x11C000, 0xCDA2, 'GetMapMetatile'),    # ($04) = metatile record, Y = which of its 4 tiles
    (0x11C000, 0xD1E7, 'GetMapScreenInfo'),  # byte from ($7A) for screen ($60, $61)
    (0x11C000, 0xD345, 'CheckMapRightEdge'), # camera X in metatiles + $0F - ($90/$91); carry = at the edge
    (0x11C000, 0xD381, 'CheckMapBottomEdge'),# same for Y against ($70/$71)
    (0x11C000, 0xD3BD, 'SetMetatileAttribute'), # metatile's palette into the attribute buffer $0140;
                                             # $D3EC is a byte-identical copy (SetMetatileAttribute_2)
    (0x0FC000, 0xCF0C, 'CopyScreenAttributeShift'), # loop inside CopyScreenAttribute
    # Matching Diamonds: map loading and scrolling (same engine as above, run in play here).
    # $87: scroll requests, bit 0 right, 1 left, 2 down, 3 up.
    (0x19C000, 0xEB3C, 'LoadMap'),           # map $5C: bank $81, size $6E/$6F, limits $70/$71 and $90/$91, tables ($72), ($74) ...
    (0x19C000, 0xF179, 'MoveMapCamera'),     # step the camera ($5E-$67) for each request bit
    (0x19C000, 0xF248, 'DrawMapEdgeRight'),  # BuildMapColumn 16 metatiles right of the camera
    (0x19C000, 0xF287, 'DrawMapEdgeLeft'),
    (0x19C000, 0xF2A9, 'DrawMapEdgeBottom'), # BuildMapRow 15 metatiles below the camera
    (0x19C000, 0xF2ED, 'DrawMapEdgeTop'),
    (0x13C000, 0xD0ED, 'ApplyMapScroll'),
    (0x0FC000, 0xD157, 'HitCenterOfX'),      # Fire Fight: hitboxes at $0B90-$0BC0
    (0x0FC000, 0xD15E, 'HitCenterYOfX'),
    (0x0FC000, 0xD186, 'HitCenterXOfX'),
    (0x0FC000, 0xD1AE, 'HitCenterOfY'),
    (0x0FC000, 0xD1B5, 'HitCenterYOfY'),
    (0x0FC000, 0xD1DD, 'HitCenterXOfY'),
    (0x15C000, 0xF30A, 'LimitMapScrollX'),   # Sky Fighter: stop the horizontal scroll at the map's edge (CheckMapRightEdge)
    (0x19C000, 0xF3AA, 'LimitMapScrollX'),   # Matching Diamonds' variant    # Leap: add the scroll speeds $7F/$7E to ScrollX/Y and set request bits in $87
    (0x05C000, 0xFA12, 'DrawObject'),        # Fungi: second build's DrawObject
    (0x05C000, 0xE2B4, 'UploadMapRow'),      # NMI: $8B bit 4 set by BuildMapRow -> row buffer $0100 to PPU ($8C)
    (0x05C000, 0xE35E, 'UploadMapColumn'),   # NMI: $8B bit 5 set by BuildMapColumn
    (0x05C000, 0xE51E, 'RestartIrqTimer'),   # NMI: reload the VT timer from $1F when IRQEnable is set
    (0x11C000, 0xE3E8, 'RestartIrqTimer'),
    (0x05C000, 0xE5B4, 'JmpClrACTFun'),
    (0x05C000, 0xE5B7, 'JmpBiosKeyFun'),
    (0x05C000, 0xF163, 'MapScreenIndexAddX'),# Fungi's map library keeps the position in $64/$65
    (0x13C000, 0xD49D, 'UpdateScreenScrollFlags'), # camera -> map position; at a screen edge, $80 = the
    (0x17C000, 0xF48C, 'UpdateScreenScrollFlags'), # screen info's scroll bits (0-1 across, 2-3 down)
    (0x21C000, 0xE9A7, 'DrawSpriteAt'),      # Pool Pro: position in $AA/$A8
    (0x21C000, 0xFCE5, 'DrawSpriteByIndex'),
    (0x1DC000, 0xE9A9, 'LoadStageNumber'),   # Smart Monkey variant: $52 = A, $55 = 0, LoadStage
    (0x05C000, 0xFE10, 'MainLoop'),          # ClrACTFun, BiosKeyFun, game frame, wait for NMI
    # shared engine
    (0x03C000, 0xD29A, 'TestHitOverlap'),
    (0x03C000, 0xE403, 'Multiply8x8'),       # $00 * $01 -> $02/$03
]
# RAM names: JungleTac kernel source names where the source gives them,
# otherwise descriptive.  Applied only to modules built on the kernel.
KERNEL_RAM = {
    0x18: 'PPUCTRL_Shadow', 0x19: 'PPUMASK_Shadow', 0x1A: 'ScrollX', 0x1B: 'ScrollY',
    0x1E: 'Reg4106_Shadow', 0x1F: 'PortC000Val',
    0x24: 'Reg2010_Shadow', 0x25: 'Reg2018_Shadow',
    0x26: 'FrameCounter',   # 24-bit, $26-$28
    0x40: 'RandomSeed',     # RandomNext
    0x2C: 'VramQueueRead', 0x2D: 'VramQueueWrite', 0x2E: 'StateMinor', 0x2F: 'StateMajor',
    0x30: 'Addr8000Bank', 0x31: 'AddrA000Bank',
    0x34: 'PadPressed', 0x35: 'PadPressed2', 0x36: 'PadHeld', 0x37: 'PadHeld2',
    0x3A: 'IRQFunPtr', 0x3C: 'NMIFunPtr', 0x3E: 'NMIFlag',
    0x41: 'ChrBank0000', 0x42: 'ChrBank0800', 0x43: 'ChrBank1000', 0x44: 'ChrBank1400', 0x45: 'ChrBank1800', 0x46: 'ChrBank1C00',
    0x47: 'IRQEnable', 0x48: 'LaunchChrBase', 0x49: 'LaunchSubGame',
    0x0200: 'OAMBuffer', 0x0300: 'VramQueue', 0x0400: 'PaletteBuffer',
    # object ("EVT") table: EVT_BEG = $0800, EVTMaxNum = 16 slots
    0x0800: 'EVTType',      # descriptive: object type, $FF = free slot (SpawnObject)
    0x0810: 'EVTAction',    # descriptive: animation within the type's set (EVTCVTFun)
    0x0840: 'EVTYPosiL', 0x0870: 'EVTXPosiL', 0x0890: 'EVTDispY', 0x08A0: 'EVTDispX',
    0x0970: 'EVTConvert', 0x0980: 'EVTParent', 0x0990: 'EVTSpeed', 0x09A0: 'EVTAngle',
    0x0AA0: 'EVTPROBank',
}
INLINE_JSR_SIG = bytes([0x0A, 0xA8, 0xC8, 0x68, 0x85])   # ASL A / TAY / INY / PLA / STA zp  (JumpTableA)

_rom = None
_code = None
_sigs = None
_sigs_long = {}

def loose_signature(off, maxn=12):
    """instruction sequence with immediate operands kept and every address
    operand dropped; None if shorter than 10 instructions, unless the routine
    ends (RTS/RTI/JMP) after at least 8"""
    out = []
    while off in _code:
        # a run of plain copies (LDA/STA) says little: look further
        if len(out) >= maxn and (len(out) >= maxn + 8 or
                                 any(m not in ('LDA', 'STA') for m, _, _ in out)):
            break
        mn, mode, arg, n = _code[off]
        out.append((mn, mode, arg if mode == 'imm' else None))
        if mn in ('RTS', 'RTI', 'JMP'):
            return tuple(out) if len(out) >= 8 else None
        off += n
    return tuple(out) if len(out) >= 10 else None

def init(R, code):
    global _rom, _code, _sigs, _loose
    _rom, _code = R.rom, code
    _sigs = {}
    _loose = {}
    refs = [(REF_BASE + c, n) for c, n in KERNEL.items()] + \
           [(REF2_BASE + c, n) for c, n in KERNEL2.items()] + \
           [(fx + c - 0xC000, n) for fx, c, n in KERNEL_MORE] + \
           [(ENGINE_FIXED + c - 0xC000, n) for c, n in ENGINE_LABELS.items()]
    for off, name in refs:
        s = loose_signature(off)
        if s is None: continue
        if s in _loose and _loose[s] != name: _loose[s] = None     # ambiguous
        else: _loose[s] = name
    # longer signatures first, to tell apart routines whose first 10
    # instructions are the same
    global _sigs_long
    _sigs_long = {}
    for off, fixed, name in [(REF_BASE + c, REF_BASE + 0xC000, n) for c, n in KERNEL.items()] + \
                            [(fx + c - 0xC000, fx, n) for fx, c, n in KERNEL_MORE] + \
                            [(REF2_BASE + c, REF2_BASE + 0xC000, n) for c, n in KERNEL2.items()]:
        s = signature(off, fixed, maxn=24)
        if s and len(s) >= 12: _sigs_long.setdefault(s, name)
    for cpu, name in KERNEL.items():
        s = signature(REF_BASE + cpu, REF_BASE + 0xC000)
        if s and len(s) >= 3:
            _sigs.setdefault(s, name)
    for fixed, cpu, name in KERNEL_MORE:
        s = signature(fixed + cpu - 0xC000, fixed)
        if s and len(s) >= 3:
            _sigs.setdefault(s, name)
    for cpu, name in KERNEL2.items():
        s = signature(REF2_BASE + cpu, REF2_BASE + 0xC000)
        if s and len(s) >= 3:
            _sigs.setdefault(s, name)

def signature(off, fixed, maxn=10, depth=1):
    """instruction sequence at file offset off (absolute operands >= $8000
    wildcarded); a JSR into the fixed bank also includes the callee's start"""
    out = []
    while len(out) < maxn and off in _code:
        mn, mode, arg, n = _code[off]
        if mode in ('abs', 'abx', 'aby', 'ind') and arg >= 0x8000: a = None
        else: a = arg
        d = _shift_by_fixed.get(fixed, 0)     # kernel zero page moved up (zp_shift)
        if d and mode in ('zp', 'zpx', 'zpy', 'izx', 'izy') and arg >= 0x18 + d: a = arg - d
        out.append((mn, mode, a))
        if mn == 'JSR' and arg >= 0xC000 and depth > 0:
            out.append(signature(fixed + arg - 0xC000, fixed, 6, depth - 1))
        if mn in ('RTS', 'RTI', 'JMP'): break
        off += n
    return tuple(out)

def kernel_module(m):
    """True if the module's main loop is the JungleTac kernel (checked by signature)."""
    return m['name'] in _kernel_mods

_kernel_mods = set()
def find_kernel_modules(mods):
    want = {'WaitNMI', 'AllEVTCVTFun', 'MapRomA000'}
    for m in mods:
        if m['name'] == 'menu': continue
        found = set()
        base = m['fixed']
        v = _rom[m['start'] + m['size'] - 4:m['start'] + m['size'] - 2]
        reset = base + (v[0] | v[1] << 8) - 0xC000
        for off in range(base, base + 0x4000):
            if off in _code:
                n = name_for(m, off, None, exact=True)
                # ProMain counts only at the RESET vector: ReturnToMenu starts with the same code
                if n in want or (n == 'ProMain' and off == reset): found.add(n)
        # ProMain sets up the kernel zero page ($3A-$3E, $47, $1F, $25/$48/$49),
        # so a module whose reset matches it shares the kernel RAM layout.
        if found == want or 'ProMain' in found: _kernel_mods.add(m['name'])

_evt_slots = {}
INIT_OBJECT_SIG = bytes.fromhex('a000b1049d0008c8b1049d')   # InitObject: type, then the 2nd property

def evt_slots(m):
    """EVTMaxNum of a module: the stride InitObject uses (16 unless found otherwise)"""
    if m['name'] not in _evt_slots:
        r = _rom[m['fixed']:m['fixed'] + 0x4000]
        i = r.find(INIT_OBJECT_SIG)
        n = 16
        if i >= 0 and r[i + len(INIT_OBJECT_SIG) + 1] == 0x08:
            n = r[i + len(INIT_OBJECT_SIG)]
        _evt_slots[m['name']] = n
    return _evt_slots[m['name']]

_zp_shift = {}
_shift_by_fixed = {}

def zp_shift(m):
    """how far a kernel module's zero-page variables ($18 and up) sit above the
    usual addresses: Smash Ball and Sky Mission keep them 5 bytes higher.
    Read from WriteChrBanks (LDA ChrBank0000 / STA $2016)."""
    if m['name'] not in _zp_shift:
        r = _rom[m['fixed']:m['fixed'] + 0x4000]
        i = r.find(bytes([0x8D, 0x16, 0x20]))
        while i >= 2 and r[i - 2] != 0xA5:
            i = r.find(bytes([0x8D, 0x16, 0x20]), i + 1)
        d = r[i - 1] - 0x41 if i >= 2 else 0
        _zp_shift[m['name']] = d if 0 <= d < 16 else 0
        if _zp_shift[m['name']]: _shift_by_fixed[m['fixed']] = _zp_shift[m['name']]
    return _zp_shift[m['name']]

# Per-game RAM names read from data/ram/<module>.txt, one per line:
#   ADDR Name ; what it holds          (one variable)
#   ADDR-LAST Name ; what it holds     (a table: operands inside it become Name+k)
# ADDR and LAST are hex CPU addresses below $2000.
RAM_DIR = os.path.join(os.path.dirname(os.path.dirname(os.path.abspath(__file__))), 'data', 'ram')
_ram_files = {}

def ram_file(m):
    """{address: (name, offset)} for every byte a module's RAM names cover, and
    the list of (address, last, name, note) definitions"""
    if m['name'] not in _ram_files:
        cover, defs = {}, []
        p = os.path.join(RAM_DIR, m['name'] + '.txt')
        if os.path.exists(p):
            for ln in open(p):
                body, _, note = ln.partition(';')
                f = body.split()
                if len(f) < 2: continue
                a, _, z = f[0].partition('-')
                a = int(a, 16); z = int(z, 16) if z else a
                defs.append((a, z, f[1], note.strip() or None))
                for x in range(a, z + 1): cover.setdefault(x, (f[1], x - a))
        _ram_files[m['name']] = (cover, defs)
    return _ram_files[m['name']]

def ram_name(m, a):
    k = _kernel_ram_name(m, a)
    if k: return k
    hit = ram_file(m)[0].get(a)
    if hit: return hit[0] + ('+%d' % hit[1] if hit[1] else '')
    return None

def _kernel_ram_name(m, a):
    if m['name'] not in _kernel_mods: return None
    d = zp_shift(m)
    if d and a < 0x100:
        return KERNEL_RAM.get(a - d) if a - d >= 0x18 else None
    # the object table's layout depends on EVTMaxNum; only EVTType is fixed
    if 0x0810 <= a < 0x0B00 and evt_slots(m) != 16: return None
    return KERNEL_RAM.get(a)

def is_inline_jsr(R, m, target):
    if target < 0xC000: return False
    f = m['fixed'] + target - 0xC000
    # JumpTableA, or the shared engine's copy at $F9B0 that first saves Y (STY zp)
    return R.rom[f:f + 5] == INLINE_JSR_SIG or \
        (R.rom[f] == 0x84 and R.rom[f + 2:f + 7] == INLINE_JSR_SIG)

def name_for(m, f, cpu, exact=False):
    if _code is None or f not in _code: return None
    zp_shift(m)
    nm = _sigs_long.get(signature(f, m['fixed'], maxn=24))
    s = signature(f, m['fixed'])
    if nm is None: nm = _sigs.get(s) if len(s) >= 3 else None
    if nm is None and not exact and m['fixed'] <= f < m['fixed'] + 0x4000 and m['name'] != 'menu':
        ls = loose_signature(f)
        if ls is not None: nm = _loose.get(ls)
    if nm is None: nm = _spawn_wrapper(m, f)
    return nm

def _spawn_wrapper(m, f):
    """LDA #a / STA $06 / LDA #b / STA $07 / JSR SpawnObject / RTS: spawn an
    object in the first free slot from a to b-1"""
    b = _rom[f:f + 12]
    if len(b) < 12 or b[0] != 0xA9 or b[2:4] != b'\x85\x06' or b[4] != 0xA9 \
       or b[6:8] != b'\x85\x07' or b[8] != 0x20 or b[11] != 0x60: return None
    t = b[9] | b[10] << 8
    if t < 0xC000 or name_for(m, m['fixed'] + t - 0xC000, t) != 'SpawnObject': return None
    lo, hi = b[1], b[5] - 1
    if hi < lo: return None
    return 'SpawnObjectSlot%d' % lo if lo == hi else 'SpawnObjectSlots%dto%d' % (lo, hi)

# ---------------------------------------------------------------- boot menu
MENU_FIXED = 0x07C000
def _menu(cpu): return MENU_FIXED + cpu - 0xC000
MENU_LABELS = {
    0xC495: 'CategoryFirstEntry',
    0xC49A: 'CategoryEntryCount',
    0xC96D: 'GameNamePointers',
    0xCC06: 'MenuOrderToGame',
    0xCC38: 'LaunchSubGame',       # left at $01FF for the game kernel ($49)
    0xCC6A: 'LaunchChrBase',       # left at $01FE ($48)
    0xCC9C: 'LaunchReg2018',       # $2018, also left at $01FD ($25)
    0xCCCE: 'LaunchReg201A',
    0xCD00: 'LaunchReg410A',
    0xCD32: 'LaunchReg410B',
    0xCD64: 'LaunchReg4106',
    0xCD96: 'LaunchReg4100',
    0xCE9F: 'LaunchStub',          # copied to $0100 and run from RAM
    0xD5E2: 'PowerResetStub',
    0xC92E: 'LcdInit',
    0xC94D: 'LcdSendByte',
    0xC8FE: 'CheckWarmBootSignature',
    0xC919: 'SetWarmBootSignature',
    0xC635: 'DrawGameNameA',
    0xC649: 'DrawGameNameB',
    0xCDC8: 'LaunchSelectedGame',
}
MENU_COMMENTS = {
    0xC96D: 'pointers to the 50 game names, indexed by game (launch-table) number',
    0xCC06: 'menu position -> game number; categories are consecutive slices (CategoryFirstEntry/Count)',
    0xCC38: 'launch tables: 8 parallel arrays of 50 bytes, pushed to the stack by LaunchSelectedGame and popped by LaunchStub. Sub-game numbers used: 0-3, 5-9; 4 is never listed (docs/unused.md)',
    0xC92E: 'bit-bangs two bytes ($0A, $AE) to the LCD controller through $4112/$4113 (inferred)',
    0xC8FE: 'RAM $0FFC-$0FFF = 00 55 AA FF marks a warm boot (returning from a game)',
}

# ---------------------------------------------------------------- shared engine
ENGINE_FIXED = 0x03C000
ENGINE_LABELS = {
    0xC25E: 'SubGameIRQHooks',     # 10 words, indexed by sub-game ($90 & $0F); stored in $38/$39
    0xC272: 'SubGameNMIHooks',     # 10 words; stored in $3A/$3B
    0xE1B5: 'SetStateMajor',       # StateMajor is $2D here, StateMinor $2C
    0xE1BC: 'NextStateMajor',
    0xE1CA: 'IncStateMajor',
    0xE1D1: 'SetStateMinor',
    0xE1D4: 'NextStateMinor',
    0xE1DE: 'IncStateMinor',
    0xE1E1: 'MapRom8000',          # MMC3 R6 = $2E
    0xC2CB: 'StartSubGame',        # map SubGameBank[$90] at $A000, then jump to the sub-game's entry
    0xC2F3: 'SubGameBank',         # $A000 bank ($2F) of each sub-game
    0xC2FF: 'ClearGameRAM',        # zero $91-$EF and $0400-$06FF (keeps $90)
    0xC344: 'SubGameKeepHooks',    # $FF: the sub-game sets its own hooks; $00: the defaults are installed
    0xC34E: 'PlaySubGameMusic',    # $07CD = sub-game number
    0xC356: 'StopMusic',           # $07CD = $FE
    # kernel routines of this older, cartridge build (8 objects at $0400-$05FF;
    # banks through the MMC3 registers $8000/$8001)
    0xE028: 'RandomNext',
    0xE14E: 'FlushVramQueue',      # queue at $0300, pointers $2A/$2B
    0xE1EE: 'MapRomA000',          # MMC3 R7 = $2F
    0xE258: 'UpdatePadEdges',
    0xE3EB: 'ClearPaletteBuffer',
    0xE6CB: 'EVTCVTFun',
    0xE79A: 'EVTRunFun',           # jmp (object's routine $0510/$0518,X)
    0xE7A8: 'ClearObject',
    0xE7E0: 'EVTActFun',
    0xE844: 'EVTPosiFun',
    0xE85B: 'MoveObjectY',
    0xE918: 'MoveObjectX',
    0xE9D5: 'ClearObjectAccelY',    # $05A0-$05B0 (MoveObjectY adds it to the Y speed)
    0xE9E1: 'ClearObjectAccelX',    # $05B8-$05C8
    0xE9F4: 'StopObjectY',          # Y speed $0488-$0498
    0xEA00: 'StopObjectX',          # X speed $04A0-$04B0
    0xEA30: 'SetObjectSpeed',
    0xEA61: 'ClearAllObjects',      # ClearObject for the 8 slots (no sprite clearing, unlike the kernel's)
    0xEB81: 'GetObjectPosition',
    0xE0B1: 'UploadPalette',        # 32 bytes from the stack page ($0160) to PPU $3F00
    0xE1FB: 'WriteChrBanks',        # CHR banks $3F-$44 through the MMC3-style ports $8000/$8001 (regs 0-5)
    0xF9B0: 'JumpTableY',           # JumpTableA that keeps Y (saved in $D0)    # $12/$13 = $0420/$0428, $14/$15 = $0438/$0440
    0xEA89: 'SpawnObjectSlot0',
    0xEA95: 'SpawnObjectSlots1to5',
    0xEAA1: 'SpawnObjectSlots6to7',
    0xEAD1: 'SpawnObject',
    0xEAEC: 'InitObject',
    0xF22F: 'DrawObjects',
    0xF29F: 'DrawObject',
    0xF399: 'DrawSpriteRecord',
    0xF5DD: 'AllEVTCVTFun',
    0xF5F7: 'AllEVTPosiFun',
    0xF609: 'PlayerRunFun',        # object 0
    0xF623: 'AllEVTRunFunFrom1',   # objects 1-7
    0xF63D: 'AllEVTActFun',
    0xF6C2: 'DefaultNMIHook',
    0xF738: 'DefaultIRQHook',
    0xF762: 'IRQHookMotorRally',   # sub-game 1
    0xF81C: 'IRQHookAirWar',       # sub-game 3
    0xF84E: 'IRQHookAeroEngine',   # sub-game 4, not on the menu
    0xF8AD: 'NMIHookAirWar',
    0xF930: 'NMIHookAeroEngine',
}

# The engine's sub-games, by sub-game number ($90 & $0F).  StartSubGame maps
# SubGameBank[k] at $A000 and jumps through the table after its JumpTableA call.
SUBGAMES = ['BanditRacer', 'MotorRally', 'RiverRacing', 'AirWar', 'AeroEngine',
            'ButterflyCatch', 'Pipelines', 'BirdDroppings', 'GoBall', 'SpinBall']
ENGINE_BASE = 0x020000

def subgame_entries(rom):
    """[(file offset of sub-game k's entry, name prefix)]"""
    tab = ENGINE_FIXED + 0xC2DF - 0xC000; bank = ENGINE_FIXED + 0xC2F3 - 0xC000
    out = []
    for k, nm in enumerate(SUBGAMES):
        a = rom[tab + 2 * k] | rom[tab + 2 * k + 1] << 8
        out.append((ENGINE_BASE + rom[bank + k] * 0x2000 + a - 0xA000, nm))
    return out

def subgame_for(rom, f):
    """name prefix of the sub-game whose entry is at or shortly before file offset f
    (same 8 KB bank, at most $80 bytes before)"""
    for e, nm in subgame_entries(rom):
        if e // 0x2000 == f // 0x2000 and 0 <= f - e <= 0x80: return nm
    return None

# Earth'sstarfighter is not built on the kernel: its own engine, fixed bank
# $0BC000 (CPU $C000-$FFFF), keeps its variables in WRAM $6000-$7FFF
G09_FIXED = 0x0BC000
G09_LABELS = {
    0xDE2A: 'SetBank8000', 0xDE2E: 'MapBank0At8000', 0xDE36: 'MapSceneBank',
    0xDE3E: 'RunScene', 0xDEC5: 'LoadScenePalette',
    0xE700: 'Main', 0xEA5B: 'FlushTileBuffer', 0xEBE8: 'FlushAttributeBuffer',
    0xECCF: 'NmiFlushVram', 0xEDCE: 'ClearVram',
    0xEF5F: 'UpdateSound', 0xEF6F: 'MapSoundBank',
    0xFA95: 'BlackOutPalette', 0xFBA3: 'HideUnusedSprites',
    0xFBC1: 'ReadPads', 0xFC04: 'ReadPad', 0xFC2B: 'WaitFrame',
    0xFC30: 'UploadPaletteNow', 0xFC44: 'CopyToVram',
    0xFC87: 'IncSourcePointer', 0xFC8E: 'IncDestPointer', 0xFC95: 'FillMemory',
    0xFD45: 'UploadPaletteDma',
    0xC080: 'JumpIndirect06',       # jmp ($0006)
    0xC083: 'ResetBank8000',        # $32 = 0, SetBank8000 (same as MapBank0At8000)
    0xC08B: 'NumberToDigits',       # $60-$63 -> decimal digits $6F (10000s) ... $6B (units)
    0xC0D5: 'RemainderToDividend',
    0xD0E5: 'MoveObject',           # object $0608: $0828/$0850 += $060B/$060C, $0878/$08A0 += $060D/$060E
    0xFAEE: 'DrawMetasprite',       # frame $40 from the table at $8000, at $48/$49 + entry offsets, OAM from $4E
    0xFF1B: 'Divide32by16',         # $60-$63 / $64/$65 -> quotient $60-$63, remainder $68/$69
}

# Earth'sstarfighter's scenes (RunScene, $30): 0 title, 1 SELECT menu, 3 top-score table; scene 2 has
# scene 0's routines and is never selected. Set-up and run routines, in bank 1 (file $082000).
G09_BANK1 = {
    0x8899: 'TitleSetup', 0x88D8: 'TitleRun',
    0x8E11: 'SelectSetup', 0x8E49: 'SelectRun',
    0x8F49: 'SelectCursorUp', 0x8F5B: 'SelectCursorDown',   # cursor $062A, 0-3
    0x8F74: 'SelectChoose', 0x8F8E: 'SelectActions',
    0x8F96: 'SelectOnePlayer', 0x8FA7: 'SelectTwoPlayers',
    0x8FB8: 'SelectTopScore', 0x8FCF: 'SelectExit',
    0x8FD7: 'InitPlayers',          # $0401 = 1, lives $0402/$0403 = 5, scores cleared
    0x94E7: 'TopScoreSetup', 0x952D: 'TopScoreRun',
}

# Per-game names read from data/labels/<module>.txt, one per line:
#   BANK CPU Name ; what it does
# BANK is the 8 KB bank number of src/<module>/bank_BANK.s (hex), CPU its address (hex).
LABEL_DIR = os.path.join(os.path.dirname(os.path.dirname(os.path.abspath(__file__))), 'data', 'labels')
_label_files = {}

def label_file(m):
    if m['name'] not in _label_files:
        out = {}
        p = os.path.join(LABEL_DIR, m['name'] + '.txt')
        if os.path.exists(p):
            for ln in open(p):
                body, _, note = ln.partition(';')
                f = body.split()
                if len(f) < 3: continue
                off = int(f[0], 16) * 0x2000 + (int(f[1], 16) & 0x1FFF)
                out[off] = (f[2], note.strip() or None)
        _label_files[m['name']] = out
    return _label_files[m['name']]

def module_labels(m):
    return _module_labels(m) + [(off, nm) for off, (nm, _) in label_file(m).items()]

def _module_labels(m):
    if m['name'] == 'menu':
        return [(_menu(c), n) for c, n in MENU_LABELS.items()]
    if m['name'] == 'engine10':
        return [(ENGINE_FIXED + c - 0xC000, n) for c, n in ENGINE_LABELS.items()] + \
               [(e, nm + 'Main') for e, nm in subgame_entries(_rom)]
    if m['name'] == 'g09_earth_sstarfighter':
        return [(G09_FIXED + c - 0xC000, n) for c, n in G09_LABELS.items()] + \
               [(0x082000 + c - 0x8000, n) for c, n in G09_BANK1.items()]
    return []

def comment(m, off):
    if m['name'] == 'menu' and off >= MENU_FIXED:
        return MENU_COMMENTS.get(off - MENU_FIXED + 0xC000)
    e = label_file(m).get(off)
    return e[1] if e else None

# byte patterns of kernel helpers that are often never called in recorded play,
# so the CDL does not mark them as code; every copy is seeded as an entry point
SEED_PATTERNS = {
    'CopyMemory': bytes.fromhex('a000b1049102a5041869018504'),
}

def extra_entries(rom):
    out = []
    for name, pat in SEED_PATTERNS.items():
        i = rom.find(pat)
        while i >= 0:
            out.append((i, name)); i = rom.find(pat, i + 1)
    return out

def state_zp(m):
    """zero-page byte holding StateMajor: $2F in the kernel, $2D in the shared
    engine (older build); None for modules without the state machine"""
    if m['name'] == 'engine10': return 0x2D
    return 0x2F + zp_shift(m) if kernel_module(m) else None

def state_table_kind(rom, site, zp=0x2F):
    """'major' if the JumpTableA call at file offset site dispatches on the high
    nibble of StateMajor (zero page zp), 'minor' if on the low nibble, else None"""
    if rom[site - 6:site] == bytes([0xA5, zp, 0x4A, 0x4A, 0x4A, 0x4A]): return 'major'
    if rom[site - 4:site] == bytes([0xA5, zp, 0x29, 0x0F]): return 'minor'
    return None
