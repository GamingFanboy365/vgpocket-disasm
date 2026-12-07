; Road Race -- bank $0B0, file $160000-$161FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 32, untouched 8160
.segment "BANK_0B0"

    .incbin "baserom.bin", $160000, $2000   ; 0% drawn as graphics
