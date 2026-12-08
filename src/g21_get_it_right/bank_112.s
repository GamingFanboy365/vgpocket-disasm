; Get it Right -- bank $112, file $224000-$225FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 8160, untouched 32
.segment "BANK_112"

    .incbin "baserom.bin", $224000, $2000   ; 99% drawn as graphics
