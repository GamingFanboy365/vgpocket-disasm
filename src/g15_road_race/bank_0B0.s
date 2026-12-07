; Road Race -- bank $0B0, file $160000-$161FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_0B0"

    .incbin "baserom.bin", $160000, $2000   ; never accessed in recorded play
