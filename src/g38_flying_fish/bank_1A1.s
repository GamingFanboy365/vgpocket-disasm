; Flying Fish -- bank $1A1, file $342000-$343FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 7968, untouched 224
.segment "BANK_1A1"

    .incbin "baserom.bin", $342000, $2000   ; 97% drawn as graphics
