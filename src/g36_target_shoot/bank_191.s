; Target Shoot -- bank $191, file $322000-$323FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 2048, graphics 0, untouched 6144
.segment "BANK_191"

    .incbin "baserom.bin", $322000, $2000   ; 25% read by CPU
