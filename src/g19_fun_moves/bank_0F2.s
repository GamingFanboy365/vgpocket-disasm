; Fun Moves -- bank $0F2, file $1E4000-$1E5FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_0F2"

    .incbin "baserom.bin", $1E4000, $2000   ; never accessed in recorded play
