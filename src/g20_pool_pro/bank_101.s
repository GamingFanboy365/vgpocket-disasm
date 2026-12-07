; Pool Pro -- bank $101, file $202000-$203FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_101"

    .incbin "baserom.bin", $202000, $2000   ; never accessed in recorded play
