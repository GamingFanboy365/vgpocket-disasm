; JungleTac VT09 game kernel: RAM layout.
; Names follow JungleTac's own source where a copy of it survives in the ROM
; (see docs/unused.md); the others are descriptive.  Included by the modules
; whose fixed bank contains the kernel (found by signature in tools/symbols.py).

PPUCTRL_Shadow     = $18
PPUMASK_Shadow     = $19
ScrollX            = $1A
ScrollY            = $1B
Reg4106_Shadow     = $1E
PortC000Val        = $1F
Reg2010_Shadow     = $24
Reg2018_Shadow     = $25
FrameCounter       = $26
RandomSeed         = $40   ; RandomNext: $40 = $40 * 21 + 1
VramQueueRead      = $2C
VramQueueWrite     = $2D
StateMinor         = $2E
StateMajor         = $2F
Addr8000Bank       = $30
AddrA000Bank       = $31
PadPressed         = $34
PadPressed2        = $35
PadHeld            = $36
PadHeld2           = $37
IRQFunPtr          = $3A
NMIFunPtr          = $3C
NMIFlag            = $3E
ChrBank0000        = $41
ChrBank0800        = $42
ChrBank1000        = $43
ChrBank1400        = $44
ChrBank1800        = $45
ChrBank1C00        = $46
IRQEnable          = $47
LaunchChrBase      = $48
LaunchSubGame      = $49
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
