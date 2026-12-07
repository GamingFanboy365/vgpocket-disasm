; Smart Monkey -- bank $0E3, file $1C6000-$1C7FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_0E3"

    .incbin "baserom.bin", $1C6000, $2000   ; never accessed in recorded play
