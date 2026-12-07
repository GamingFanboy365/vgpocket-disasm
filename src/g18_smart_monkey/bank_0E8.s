; Smart Monkey -- bank $0E8, file $1D0000-$1D1FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_0E8"

    .incbin "baserom.bin", $1D0000, $2000   ; never accessed in recorded play
