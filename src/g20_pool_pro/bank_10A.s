; Pool Pro -- bank $10A, file $214000-$215FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 3072, graphics 0, untouched 5120
.segment "BANK_10A"

    .incbin "baserom.bin", $214000, $2000   ; 37% read by CPU
