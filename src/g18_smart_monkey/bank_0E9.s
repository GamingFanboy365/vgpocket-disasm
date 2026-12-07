; Smart Monkey -- bank $0E9, file $1D2000-$1D3FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_0E9"

    .incbin "baserom.bin", $1D2000, $2000   ; never accessed in recorded play
