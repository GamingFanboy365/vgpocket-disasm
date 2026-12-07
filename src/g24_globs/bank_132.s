; Globs -- bank $132, file $264000-$265FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 672, untouched 7520
.segment "BANK_132"

    .incbin "baserom.bin", $264000, $2000   ; 8% drawn as graphics
