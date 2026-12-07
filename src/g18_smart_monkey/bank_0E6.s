; Smart Monkey -- bank $0E6, file $1CC000-$1CDFFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_0E6"

    .incbin "baserom.bin", $1CC000, $2000   ; never accessed in recorded play
