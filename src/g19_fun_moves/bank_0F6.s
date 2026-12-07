; Fun Moves -- bank $0F6, file $1EC000-$1EDFFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_0F6"

    .incbin "baserom.bin", $1EC000, $2000   ; never accessed in recorded play
