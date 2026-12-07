; Fun Moves -- bank $0F8, file $1F0000-$1F1FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_0F8"

    .incbin "baserom.bin", $1F0000, $2000   ; never accessed in recorded play
