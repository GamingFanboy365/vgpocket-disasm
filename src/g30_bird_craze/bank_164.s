; Bird Craze -- bank $164, file $2C8000-$2C9FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 4256, untouched 3936
.segment "BANK_164"

    .incbin "baserom.bin", $2C8000, $2000   ; 51% drawn as graphics
