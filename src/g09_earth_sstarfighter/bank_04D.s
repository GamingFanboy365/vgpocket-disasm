; Earth'sstarfighter -- bank $04D, file $09A000-$09BFFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 7944, untouched 248
.segment "BANK_04D"

    .incbin "baserom.bin", $09A000, $2000   ; 96% drawn as graphics
