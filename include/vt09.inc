; VT09 (V.R. Technology "OneBus" famiclone SoC) hardware registers.
; Names for the standard 2A03/2C02 registers follow the NESdev wiki; VT
; extensions follow the NESdev wiki "VT02+ Registers" pages.

; ---- 2C02-compatible PPU ----
PPUCTRL     = $2000
PPUMASK     = $2001
PPUSTATUS   = $2002
OAMADDR     = $2003
OAMDATA     = $2004
PPUSCROLL   = $2005
PPUADDR     = $2006
PPUDATA     = $2007
; ---- VT PPU extensions ----
VT_GFXCTRL1 = $2010   ; bit1 BK16EN (4bpp BG), bit2 SP16EN (4bpp sprites), bit6 V16BEN (16-bit bus), bit7 new palette
VT_GFXCTRL2 = $2011   ; LCD line count, B/W mode, ...
VT_CHR_1000 = $2012   ; RV0: 1K CHR bank at PPU $1000
VT_CHR_1400 = $2013   ; RV1: $1400
VT_CHR_1800 = $2014   ; RV2: $1800
VT_CHR_1C00 = $2015   ; RV3: $1C00
VT_CHR_0000 = $2016   ; RV4: 2K CHR bank at PPU $0000
VT_CHR_0800 = $2017   ; RV5: 2K CHR bank at PPU $0800
VT_CHR_VA18 = $2018   ; bits 6-4 intermediate CHR bank, bit3 BKPAGE, bits 2-0 $2007 video bank
VT_GUNRESET = $2019
VT_CHR_MASK = $201A   ; bits 2-0 middle mask select, bits 7-3 RV6
VT_201B     = $201B
VT_201C     = $201C
VT_201D     = $201D
VT_201E     = $201E
VT_201F     = $201F

; ---- 2A03-compatible APU / IO ----
SQ1_VOL     = $4000
SQ1_SWEEP   = $4001
SQ1_LO      = $4002
SQ1_HI      = $4003
SQ2_VOL     = $4004
SQ2_SWEEP   = $4005
SQ2_LO      = $4006
SQ2_HI      = $4007
TRI_LINEAR  = $4008
TRI_LO      = $400A
TRI_HI      = $400B
NOISE_VOL   = $400C
NOISE_LO    = $400E
NOISE_HI    = $400F
DMC_FREQ    = $4010
DMC_RAW     = $4011
DMC_START   = $4012
DMC_LEN     = $4013
OAMDMA      = $4014   ; VT: DMA source high byte
SND_CHN     = $4015
JOY1        = $4016
JOY2        = $4017   ; write: frame counter
; ---- VT second APU and DMA ----
VT_APU2_BASE = $4020
VT_DMACTRL  = $4034   ; bits 7-4 source low nibble, bits 3-1 length, bit0 target ($2004/$2007)
VT_SND_CHN2 = $4035

; ---- VT CPU-side bank/timer registers ----
VT_OUTERBANK = $4100  ; bits 7-4 PRG outer (PA24-21), bits 3-0 CHR outer (VA24-21)
VT_TIMER_PRELOAD = $4101
VT_TIMER_RELOAD  = $4102
VT_TIMER_IRQOFF  = $4103
VT_TIMER_IRQON   = $4104
VT_BANKMODE  = $4105  ; bit7 COMR7, bit6 COMR6, bit5 internal VRAM as CHR-RAM
VT_4106      = $4106  ; bit0 H/V scroll select
VT_PRG_8000  = $4107  ; PQ0
VT_PRG_A000  = $4108  ; PQ1
VT_PRG_C000  = $4109  ; PQ2 (when $410B bit6)
VT_PRG_MIDDLE = $410A ; PQ3: middle PRG bank bits
VT_PRG_SIZE  = $410B  ; bits 2-0 window size (0=512K 1=256K 2=128K 3=64K ...), bit3 XRWB/FWEN, bit6 PQ2EN
VT_IO_CTRL   = $410D
VT_IO_DATA1  = $410E
VT_IO_DATA2  = $410F
; VG Pocket handheld board I/O (see docs/hardware.md)
VT_4112      = $4112  ; serial data out to the LCD controller (bit7 shifted out)
VT_4113      = $4113  ; serial control/strobe for the LCD controller
VT_411C      = $411C  ; written $04 to power the handheld off
VT_412C      = $412C  ; bit7: power button state (read)

; ---- MMC3-compatible ports ----
; The shared engine (engine10) maps its PRG banks, sets its CHR banks and runs its scanline
; IRQ through these (MapRom8000, MapRomA000, WriteChrBanks, RestartIrqTimer); Road Works writes
; its $4106 shadow to $A000 as well. Written only: reads at these addresses return ROM, so
; tools/disasm.py uses the names for stores alone.
MMC3_SELECT  = $8000  ; register number: 0-5 CHR banks, 6 PRG at $8000, 7 PRG at $A000
MMC3_DATA    = $8001  ; bank number for the register selected at $8000
MMC3_MIRROR  = $A000  ; nametable mirroring
MMC3_IRQ_LATCH  = $C000  ; scanline counter reload value
MMC3_IRQ_RELOAD = $C001  ; reload the counter
MMC3_IRQ_OFF = $E000  ; acknowledge and disable the IRQ
MMC3_IRQ_ON  = $E001  ; enable the IRQ
