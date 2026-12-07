; Boot menu -- bank $00E, file $01C000-$01DFFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 2048, untouched 6144
.segment "BANK_00E"

    .incbin "baserom.bin", $01C000, $2000   ; 25% drawn as graphics
