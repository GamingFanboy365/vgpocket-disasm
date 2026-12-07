; Flying Fish -- bank $1A0, file $340000-$341FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 1, graphics 0, untouched 8191
.segment "BANK_1A0"

    .incbin "baserom.bin", $340000, $2000   ; 0% read by CPU
