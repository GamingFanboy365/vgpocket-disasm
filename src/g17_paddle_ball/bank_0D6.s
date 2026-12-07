; Paddle Ball -- bank $0D6, file $1AC000-$1ADFFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_0D6"

    .incbin "baserom.bin", $1AC000, $2000   ; never accessed in recorded play
