; Paddle Ball -- bank $0DA, file $1B4000-$1B5FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 8064, untouched 128
.segment "BANK_0DA"

    .incbin "baserom.bin", $1B4000, $2000   ; 98% drawn as graphics
