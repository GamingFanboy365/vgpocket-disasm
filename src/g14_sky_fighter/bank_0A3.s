; Sky Fighter -- bank $0A3, file $146000-$147FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_0A3"

    .incbin "baserom.bin", $146000, $2000   ; never accessed in recorded play
