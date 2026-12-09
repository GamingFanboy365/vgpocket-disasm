; Smart Monkey -- bank $0E2, file $1C4000-$1C5FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 6528, untouched 1664
.segment "BANK_0E2"

    .incbin "baserom.bin", $1C4000, $2000   ; 79% drawn as graphics
