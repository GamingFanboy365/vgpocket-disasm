; Boot menu -- bank $030, file $060000-$061FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_030"

    .incbin "baserom.bin", $060000, $2000   ; never accessed in recorded play
