; Smart Monkey -- bank $0EB, file $1D6000-$1D7FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_0EB"

    .incbin "baserom.bin", $1D6000, $2000   ; never accessed in recorded play
