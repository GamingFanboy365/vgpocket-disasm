; Road Ace -- bank $1CA, file $394000-$395FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_1CA"

    .incbin "baserom.bin", $394000, $2000   ; never accessed in recorded play
