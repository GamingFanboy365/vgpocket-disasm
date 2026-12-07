; Sea Destroyer -- bank $1D0, file $3A0000-$3A1FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 3840, untouched 4352
.segment "BANK_1D0"

    .incbin "baserom.bin", $3A0000, $2000   ; 46% drawn as graphics
