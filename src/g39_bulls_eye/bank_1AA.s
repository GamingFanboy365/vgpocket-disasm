; Bulls-eye -- bank $1AA, file $354000-$355FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 2048, untouched 6144
.segment "BANK_1AA"

    .incbin "baserom.bin", $354000, $2000   ; 25% drawn as graphics
