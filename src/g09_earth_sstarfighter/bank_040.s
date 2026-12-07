; Earth'sstarfighter -- bank $040, file $080000-$081FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 1390, graphics 64, untouched 6753
.segment "BANK_040"

    .incbin "baserom.bin", $080000, $2000   ; 0% drawn as graphics, 16% read by CPU
