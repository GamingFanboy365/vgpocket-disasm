; Sky Fighter -- bank $0A1, file $142000-$143FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 7008, untouched 1184
.segment "BANK_0A1"

    .incbin "baserom.bin", $142000, $2000   ; 85% drawn as graphics
