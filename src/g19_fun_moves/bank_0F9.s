; Fun Moves -- bank $0F9, file $1F2000-$1F3FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 1472, untouched 6720
.segment "BANK_0F9"

    .incbin "baserom.bin", $1F2000, $2000   ; 17% drawn as graphics
