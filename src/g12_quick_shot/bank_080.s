; Quick Shot -- bank $080, file $100000-$101FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 352, graphics 146, untouched 7704
.segment "BANK_080"

    .incbin "baserom.bin", $100000, $2000   ; 1% drawn as graphics, 4% read by CPU
