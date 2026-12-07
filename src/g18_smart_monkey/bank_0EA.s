; Smart Monkey -- bank $0EA, file $1D4000-$1D5FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_0EA"

    .incbin "baserom.bin", $1D4000, $2000   ; never accessed in recorded play
