; Fun Moves -- bank $0F4, file $1E8000-$1E9FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_0F4"

    .incbin "baserom.bin", $1E8000, $2000   ; never accessed in recorded play
