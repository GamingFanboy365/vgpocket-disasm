; Shared engine (10 games) -- bank $012, file $024000-$025FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 1507, graphics 0, untouched 6685
.segment "BANK_012"

    .incbin "baserom.bin", $024000, $2000   ; 18% read by CPU
