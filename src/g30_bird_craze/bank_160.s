; Bird Craze -- bank $160, file $2C0000-$2C1FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_160"

    .incbin "baserom.bin", $2C0000, $2000   ; never accessed in recorded play
