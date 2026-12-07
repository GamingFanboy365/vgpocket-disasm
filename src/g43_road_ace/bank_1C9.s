; Road Ace -- bank $1C9, file $392000-$393FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 8000, untouched 192
.segment "BANK_1C9"

    .incbin "baserom.bin", $392000, $2000   ; 97% drawn as graphics
