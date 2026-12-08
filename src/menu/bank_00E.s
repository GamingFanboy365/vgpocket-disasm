; Boot menu -- bank $00E, file $01C000-$01DFFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 3520, untouched 4672
.segment "BANK_00E"

    .incbin "baserom.bin", $01C000, $2000   ; 42% drawn as graphics
