; Fun Moves -- bank $0F3, file $1E6000-$1E7FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_0F3"

    .incbin "baserom.bin", $1E6000, $2000   ; never accessed in recorded play
