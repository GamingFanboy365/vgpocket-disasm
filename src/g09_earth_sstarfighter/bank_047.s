; Earth'sstarfighter -- bank $047, file $08E000-$08FFFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 136, untouched 8056
.segment "BANK_047"

    .incbin "baserom.bin", $08E000, $2000   ; 1% drawn as graphics
