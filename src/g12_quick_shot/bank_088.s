; Quick Shot -- bank $088, file $110000-$111FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 5760, untouched 2432
.segment "BANK_088"

    .incbin "baserom.bin", $110000, $2000   ; 70% drawn as graphics
