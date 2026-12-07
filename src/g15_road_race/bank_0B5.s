; Road Race -- bank $0B5, file $16A000-$16BFFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 6880, untouched 1312
.segment "BANK_0B5"

    .incbin "baserom.bin", $16A000, $2000   ; 83% drawn as graphics
