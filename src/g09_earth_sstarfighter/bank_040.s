; Earth'sstarfighter -- bank $040, file $080000-$081FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 3702, graphics 128, untouched 4474
.segment "BANK_040"

    .incbin "baserom.bin", $080000, $2000   ; 1% drawn as graphics, 45% read by CPU
