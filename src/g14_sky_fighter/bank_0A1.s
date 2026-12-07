; Sky Fighter -- bank $0A1, file $142000-$143FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_0A1"

    .incbin "baserom.bin", $142000, $2000   ; never accessed in recorded play
