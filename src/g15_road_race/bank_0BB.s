; Road Race -- bank $0BB, file $176000-$177FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 2451, graphics 0, untouched 5741
.segment "BANK_0BB"

    .incbin "baserom.bin", $176000, $2000   ; 29% read by CPU
