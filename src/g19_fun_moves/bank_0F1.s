; Fun Moves -- bank $0F1, file $1E2000-$1E3FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 6496, untouched 1696
.segment "BANK_0F1"

    .incbin "baserom.bin", $1E2000, $2000   ; 79% drawn as graphics
