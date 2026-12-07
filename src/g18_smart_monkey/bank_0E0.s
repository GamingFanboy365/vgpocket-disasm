; Smart Monkey -- bank $0E0, file $1C0000-$1C1FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 72, untouched 8120
.segment "BANK_0E0"

    .incbin "baserom.bin", $1C0000, $2000   ; 0% drawn as graphics
