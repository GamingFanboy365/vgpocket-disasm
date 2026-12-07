; Shared engine (10 games) -- bank $010, file $020000-$021FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 4135, graphics 0, untouched 4057
.segment "BANK_010"

    .incbin "baserom.bin", $020000, $2000   ; 50% read by CPU
