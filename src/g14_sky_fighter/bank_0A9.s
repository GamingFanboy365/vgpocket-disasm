; Sky Fighter -- bank $0A9, file $152000-$153FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 1472, untouched 6720
.segment "BANK_0A9"

    .incbin "baserom.bin", $152000, $2000   ; 17% drawn as graphics
