; Earth'sstarfighter -- bank $04D, file $09A000-$09BFFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_04D"

    .incbin "baserom.bin", $09A000, $2000   ; never accessed in recorded play
