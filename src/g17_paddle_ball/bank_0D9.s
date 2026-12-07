; Paddle Ball -- bank $0D9, file $1B2000-$1B3FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 32, untouched 8160
.segment "BANK_0D9"

    .incbin "baserom.bin", $1B2000, $2000   ; 0% drawn as graphics
