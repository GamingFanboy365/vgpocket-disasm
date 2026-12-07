; Earth'sstarfighter -- bank $04F, file $09E000-$09FFFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_04F"

    .incbin "baserom.bin", $09E000, $2000   ; never accessed in recorded play
