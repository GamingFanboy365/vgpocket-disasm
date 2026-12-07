; Smart Monkey -- bank $0E2, file $1C4000-$1C5FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_0E2"

    .incbin "baserom.bin", $1C4000, $2000   ; never accessed in recorded play
