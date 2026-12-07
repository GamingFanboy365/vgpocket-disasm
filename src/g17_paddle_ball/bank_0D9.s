; Paddle Ball -- bank $0D9, file $1B2000-$1B3FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_0D9"

    .incbin "baserom.bin", $1B2000, $2000   ; never accessed in recorded play
