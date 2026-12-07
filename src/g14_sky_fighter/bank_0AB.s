; Sky Fighter -- bank $0AB, file $156000-$157FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 1167, graphics 0, untouched 7025
.segment "BANK_0AB"

    .incbin "baserom.bin", $156000, $2000   ; 14% read by CPU
