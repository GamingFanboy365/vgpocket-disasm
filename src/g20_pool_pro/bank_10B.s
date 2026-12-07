; Pool Pro -- bank $10B, file $216000-$217FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 1736, graphics 0, untouched 6456
.segment "BANK_10B"

    .incbin "baserom.bin", $216000, $2000   ; 21% read by CPU
