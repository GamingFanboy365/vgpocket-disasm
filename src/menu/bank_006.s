; Boot menu -- bank $006, file $00C000-$00DFFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 3392, untouched 4800
.segment "BANK_006"

    .incbin "baserom.bin", $00C000, $2000   ; 41% drawn as graphics
