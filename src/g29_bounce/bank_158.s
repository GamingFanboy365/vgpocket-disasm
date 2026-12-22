; Bounce -- bank $158, file $2B0000-$2B1FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 7904, untouched 288
.segment "BANK_158"

    .incbin "baserom.bin", $2B0000, $2000   ; 96% drawn as graphics
