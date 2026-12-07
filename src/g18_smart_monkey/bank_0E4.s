; Smart Monkey -- bank $0E4, file $1C8000-$1C9FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_0E4"

    .incbin "baserom.bin", $1C8000, $2000   ; never accessed in recorded play
