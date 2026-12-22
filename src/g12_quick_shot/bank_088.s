; Quick Shot -- bank $088, file $110000-$111FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 7072, untouched 1120
.segment "BANK_088"

    .incbin "baserom.bin", $110000, $2000   ; 86% drawn as graphics
