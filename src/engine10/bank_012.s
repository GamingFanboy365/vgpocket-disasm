; Shared engine (10 games) -- bank $012, file $024000-$025FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 1221, graphics 0, untouched 6971
.segment "BANK_012"

    .incbin "baserom.bin", $024000, $2000   ; 14% read by CPU
