; Sky Mission -- bank $1D9, file $3B2000-$3B3FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 3584, untouched 4608
.segment "BANK_1D9"

    .incbin "baserom.bin", $3B2000, $2000   ; 43% drawn as graphics
