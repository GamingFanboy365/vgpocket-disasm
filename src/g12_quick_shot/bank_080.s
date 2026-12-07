; Quick Shot -- bank $080, file $100000-$101FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 352, graphics 80, untouched 7770
.segment "BANK_080"

    .incbin "baserom.bin", $100000, $2000   ; 0% drawn as graphics, 4% read by CPU
