; Boot menu -- bank $007, file $00E000-$00FFFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 5848, untouched 2344
.segment "BANK_007"

    .incbin "baserom.bin", $00E000, $2000   ; 71% drawn as graphics
