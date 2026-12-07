; Boot menu -- bank $030, file $060000-$061FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 8032, untouched 160
.segment "BANK_030"

    .incbin "baserom.bin", $060000, $2000   ; 98% drawn as graphics
