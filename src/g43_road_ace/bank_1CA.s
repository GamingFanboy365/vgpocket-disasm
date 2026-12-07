; Road Ace -- bank $1CA, file $394000-$395FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 6368, untouched 1824
.segment "BANK_1CA"

    .incbin "baserom.bin", $394000, $2000   ; 77% drawn as graphics
