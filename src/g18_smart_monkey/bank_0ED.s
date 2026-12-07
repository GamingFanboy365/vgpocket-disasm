; Smart Monkey -- bank $0ED, file $1DA000-$1DBFFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 3081, graphics 0, untouched 5111
.segment "BANK_0ED"

    .incbin "baserom.bin", $1DA000, $2000   ; 37% read by CPU
