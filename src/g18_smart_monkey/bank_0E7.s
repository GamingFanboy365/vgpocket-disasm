; Smart Monkey -- bank $0E7, file $1CE000-$1CFFFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_0E7"

    .incbin "baserom.bin", $1CE000, $2000   ; never accessed in recorded play
