; JungleTac VT09 game kernel: RAM layout.
; Names follow JungleTac's own source where a copy of it survives in the ROM
; (see docs/unused.md); the others are descriptive.  Included by the modules
; whose fixed bank contains the kernel (found by signature in tools/symbols.py).

; Smash Ball and Sky Mission keep the kernel zero page 5 bytes higher: their
; main.s sets ZP_SHIFT = 5 before including this file.
.ifndef ZP_SHIFT
ZP_SHIFT = 0
.endif

PPUCTRL_Shadow     = $18 + ZP_SHIFT
PPUMASK_Shadow     = $19 + ZP_SHIFT
ScrollX            = $1A + ZP_SHIFT
ScrollY            = $1B + ZP_SHIFT
Reg4106_Shadow     = $1E + ZP_SHIFT
PortC000Val        = $1F + ZP_SHIFT
Reg2010_Shadow     = $24 + ZP_SHIFT
Reg2018_Shadow     = $25 + ZP_SHIFT
FrameCounter       = $26 + ZP_SHIFT
RandomSeed         = $40 + ZP_SHIFT   ; RandomNext: $40 = $40 * 21 + 1
VramQueueRead      = $2C + ZP_SHIFT
VramQueueWrite     = $2D + ZP_SHIFT
StateMinor         = $2E + ZP_SHIFT
StateMajor         = $2F + ZP_SHIFT
Addr8000Bank       = $30 + ZP_SHIFT
AddrA000Bank       = $31 + ZP_SHIFT
PadPressed         = $34 + ZP_SHIFT
PadPressed2        = $35 + ZP_SHIFT
PadHeld            = $36 + ZP_SHIFT
PadHeld2           = $37 + ZP_SHIFT
IRQFunPtr          = $3A + ZP_SHIFT
NMIFunPtr          = $3C + ZP_SHIFT
NMIFlag            = $3E + ZP_SHIFT
ChrBank0000        = $41 + ZP_SHIFT
ChrBank0800        = $42 + ZP_SHIFT
ChrBank1000        = $43 + ZP_SHIFT
ChrBank1400        = $44 + ZP_SHIFT
ChrBank1800        = $45 + ZP_SHIFT
ChrBank1C00        = $46 + ZP_SHIFT
IRQEnable          = $47 + ZP_SHIFT
LaunchChrBase      = $48 + ZP_SHIFT
LaunchSubGame      = $49 + ZP_SHIFT
OAMBuffer          = $0200
VramQueue          = $0300
PaletteBuffer      = $0400
EVTType            = $0800   ; descriptive: object type, $FF = free
EVTAction          = $0810   ; descriptive: animation within the type's set
EVTYPosiL          = $0840
EVTXPosiL          = $0870
EVTDispY           = $0890
EVTDispX           = $08A0
EVTConvert         = $0970
EVTParent          = $0980
EVTSpeed           = $0990
EVTAngle           = $09A0
EVTPROBank         = $0AA0
