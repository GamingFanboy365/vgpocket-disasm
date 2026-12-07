; Boot menu -- bank $007, file $00E000-$00FFFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 2528, untouched 5664
.segment "BANK_007"

    .incbin "baserom.bin", $00E000, $2000   ; 30% drawn as graphics
