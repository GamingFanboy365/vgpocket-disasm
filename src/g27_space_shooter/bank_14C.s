; Space Shooter -- bank $14C, file $298000-$299FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 1427, graphics 0, untouched 6765
.segment "BANK_14C"

    .incbin "baserom.bin", $298000, $2000   ; 17% read by CPU
