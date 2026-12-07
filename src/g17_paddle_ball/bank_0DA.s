; Paddle Ball -- bank $0DA, file $1B4000-$1B5FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_0DA"

    .incbin "baserom.bin", $1B4000, $2000   ; never accessed in recorded play
