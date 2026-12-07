; Pool Pro -- bank $100, file $200000-$201FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_100"

    .incbin "baserom.bin", $200000, $2000   ; never accessed in recorded play
