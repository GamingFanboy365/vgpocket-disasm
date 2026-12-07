; Sky Fighter -- bank $0A6, file $14C000-$14DFFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 24, untouched 8168
.segment "BANK_0A6"

    .incbin "baserom.bin", $14C000, $2000   ; 0% drawn as graphics
