; Boot menu -- bank $00E, file $01C000-$01DFFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 3616, untouched 4576
.segment "BANK_00E"

    .incbin "baserom.bin", $01C000, $2000   ; 44% drawn as graphics
