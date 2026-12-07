; Paddle Ball -- bank $0D5, file $1AA000-$1ABFFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 7072, untouched 1120
.segment "BANK_0D5"

    .incbin "baserom.bin", $1AA000, $2000   ; 86% drawn as graphics
