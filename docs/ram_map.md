# RAM map

Names used in the disassembly (`include/jtkernel.inc`, generated from `tools/symbols.py`). They
hold for every program built on the JungleTac kernel. The menu uses its own layout, described at
the end.

## Zero page

| Address | Name | Notes |
|---|---|---|
| $18 | `PPUCTRL_Shadow` | |
| $19 | `PPUMASK_Shadow` | |
| $1A, $1B | `ScrollX`, `ScrollY` | |
| $1E | `Reg4106_Shadow` | |
| $1F | `PortC000Val` | Set to $FF by `ProMain`. |
| $24 | `Reg2010_Shadow` | VT graphics control |
| $25 | `Reg2018_Shadow` | From $01FD at start-up |
| $26-$28 | `FrameCounter` | 24-bit |
| $2C, $2D | `VramQueueRead`, `VramQueueWrite` | VRAM update list at $0300 |
| $2E, $2F | `StateMinor`, `StateMajor` | Game state machine |
| $30, $31 | `Addr8000Bank`, `AddrA000Bank` | Bank numbers for $8000/$A000 (written shifted right once) |
| $34, $35 | `PadPressed`, `PadPressed2` | Buttons newly pressed this frame, pads 1 and 2 |
| $36, $37 | `PadHeld`, `PadHeld2` | Buttons held |
| $3A, $3B | `IRQFunPtr` | |
| $3C, $3D | `NMIFunPtr` | |
| $3E | `NMIFlag` | Bit 7 set by the main loop, cleared by the NMI |
| $41-$46 | `ChrBank0000` ... `ChrBank1C00` | Copies of $2016, $2017, $2012-$2015 |
| $47 | `IRQEnable` | |
| $48 | `LaunchChrBase` | From $01FE at start-up |
| $49 | `LaunchSubGame` | From $01FF; picks the game inside the shared engine |

Button bits in the pad bytes: 7 A, 6 B, 5 Select, 4 Start, 3 Up, 2 Down, 1 Left, 0 Right.

## Pages 2-7

| Address | Name | Notes |
|---|---|---|
| $0200-$02FF | `OAMBuffer` | Sprite table copied by OAM DMA |
| $0300-$03FF | `VramQueue` | |
| $0400-$04FF | `PaletteBuffer` | |
| $0800-$0AFF | EVT table | 16 object slots; see [kernel.md](kernel.md) |

## Boot menu

| Address | Use |
|---|---|
| $CB | Test-mode item / colour index (see [unused.md](unused.md)) |
| $0FF0 | Last state of $412C bit 7 |
| $0FF2-$0FF3 | Idle counter, reset by any button press |
| $0FF9 | Cleared when the signature is written |
| $0FFA | Category kept across a return from a game |
| $0FFC-$0FFF | Warm-boot signature 00 55 AA FF |
