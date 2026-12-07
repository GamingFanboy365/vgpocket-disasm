; Road Race -- bank $0B5, file $16A000-$16BFFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 6624, untouched 1568
.segment "BANK_0B5"

    .incbin "baserom.bin", $16A000, $2000   ; 80% drawn as graphics
