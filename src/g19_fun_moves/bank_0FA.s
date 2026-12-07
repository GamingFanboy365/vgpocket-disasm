; Fun Moves -- bank $0FA, file $1F4000-$1F5FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 640, untouched 7552
.segment "BANK_0FA"

    .incbin "baserom.bin", $1F4000, $2000   ; 7% drawn as graphics
