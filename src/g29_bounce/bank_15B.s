; Bounce -- bank $15B, file $2B6000-$2B7FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 1147, graphics 0, untouched 7045
.segment "BANK_15B"

    .incbin "baserom.bin", $2B6000, $2000   ; 14% read by CPU
