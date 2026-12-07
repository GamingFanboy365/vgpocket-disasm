; Paddle Ball -- bank $0D4, file $1A8000-$1A9FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_0D4"

    .incbin "baserom.bin", $1A8000, $2000   ; never accessed in recorded play
