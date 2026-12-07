; Road Race -- bank $0BA, file $174000-$175FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 2048, graphics 0, untouched 6144
.segment "BANK_0BA"

    .incbin "baserom.bin", $174000, $2000   ; 25% read by CPU
