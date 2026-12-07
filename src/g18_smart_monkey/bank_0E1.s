; Smart Monkey -- bank $0E1, file $1C2000-$1C3FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_0E1"

    .incbin "baserom.bin", $1C2000, $2000   ; never accessed in recorded play
