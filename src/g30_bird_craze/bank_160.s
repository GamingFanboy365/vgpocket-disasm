; Bird Craze -- bank $160, file $2C0000-$2C1FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 8032, untouched 160
.segment "BANK_160"

    .incbin "baserom.bin", $2C0000, $2000   ; 98% drawn as graphics
