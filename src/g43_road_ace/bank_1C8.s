; Road Ace -- bank $1C8, file $390000-$391FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 7968, untouched 224
.segment "BANK_1C8"

    .incbin "baserom.bin", $390000, $2000   ; 97% drawn as graphics
