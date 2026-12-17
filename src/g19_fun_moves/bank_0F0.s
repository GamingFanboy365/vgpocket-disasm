; Fun Moves -- bank $0F0, file $1E0000-$1E1FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 2, graphics 7808, untouched 384
.segment "BANK_0F0"

    .incbin "baserom.bin", $1E0000, $07A0   ; 100% drawn as graphics, 0% read by CPU
; data region $1E07A0-$1E07FF (other): graphics bank 0F0: $00 fill: the last 3 tiles (32 bytes each in the VT09 16-bit format) of the 2 KB that the PPU maps as one 1 KB CHR bank (64 tiles); the PPU fetched the 61 tiles before them, these are blank
    .incbin "baserom.bin", $1E07A0, $0800   ; 95% drawn as graphics
; data region $1E0FA0-$1E0FFF (other): graphics bank 0F0: $00 fill: the last 3 tiles of the second 64-tile (2 KB) CHR bank, blank; the PPU fetched the 61 before them
    .incbin "baserom.bin", $1E0FA0, $0800   ; 95% drawn as graphics, 0% read by CPU
; data region $1E17A0-$1E17FF (other): graphics bank 0F0: $00 fill: the last 3 tiles of the third 64-tile (2 KB) CHR bank, blank; the PPU fetched the 61 before them
    .incbin "baserom.bin", $1E17A0, $0800   ; 95% drawn as graphics
; data region $1E1FA0-$1E1FFF (other): graphics bank 0F0: $00 fill: the last 3 tiles of the fourth 64-tile (2 KB) CHR bank, blank; the PPU fetched the 61 before them
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
    .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
