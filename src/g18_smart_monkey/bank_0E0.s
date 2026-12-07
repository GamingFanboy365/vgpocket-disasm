; Smart Monkey -- bank $0E0, file $1C0000-$1C1FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 575, graphics 72, untouched 7571
.segment "BANK_0E0"

    .incbin "baserom.bin", $1C0000, $2000   ; 0% drawn as graphics, 7% read by CPU
