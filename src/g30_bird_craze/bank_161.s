; Bird Craze -- bank $161, file $2C2000-$2C3FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_161"

    .incbin "baserom.bin", $2C2000, $2000   ; never accessed in recorded play
