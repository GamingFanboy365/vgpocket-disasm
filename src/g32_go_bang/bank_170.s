; Go Bang -- bank $170, file $2E0000-$2E1FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 4, graphics 8032, untouched 160
.segment "BANK_170"

    .incbin "baserom.bin", $2E0000, $07C0   ; 100% drawn as graphics
; data region $2E07C0-$2E07FF (other): bank 170: $00 fill, the last 4 tiles of the 2 KB tile block $2E0000-$2E07FF; the PPU fetched the 124 tiles before them, never these
    .incbin "baserom.bin", $2E07C0, $0800   ; 96% drawn as graphics
; data region $2E0FC0-$2E0FFF (other): bank 170: $00 fill, the last 4 tiles of the 2 KB tile block $2E0800-$2E0FFF; the PPU fetched the tiles before them, never these
    .incbin "baserom.bin", $2E0FC0, $0820   ; 96% drawn as graphics, 0% read by CPU
; data region $2E17E0-$2E17FF (other): bank 170: $00 fill, the last 2 tiles of the 2 KB tile block $2E1000-$2E17FF; the PPU fetched the tiles before them, never these
    .incbin "baserom.bin", $2E17E0, $0820   ; 98% drawn as graphics
