; Earth'sstarfighter -- bank $040, file $080000-$081FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 1390, graphics 128, untouched 6689
.segment "BANK_040"

    .incbin "baserom.bin", $080000, $2000   ; 1% drawn as graphics, 16% read by CPU
