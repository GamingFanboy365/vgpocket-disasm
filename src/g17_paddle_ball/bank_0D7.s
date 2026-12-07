; Paddle Ball -- bank $0D7, file $1AE000-$1AFFFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_0D7"

    .incbin "baserom.bin", $1AE000, $2000   ; never accessed in recorded play
