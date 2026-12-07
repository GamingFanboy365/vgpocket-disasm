; Road Ace -- bank $1CC, file $398000-$399FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_1CC"

    .incbin "baserom.bin", $398000, $2000   ; never accessed in recorded play
