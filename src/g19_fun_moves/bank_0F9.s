; Fun Moves -- bank $0F9, file $1F2000-$1F3FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_0F9"

    .incbin "baserom.bin", $1F2000, $2000   ; never accessed in recorded play
