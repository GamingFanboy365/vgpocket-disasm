; Road Ace -- bank $1CB, file $396000-$397FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_1CB"

    .incbin "baserom.bin", $396000, $2000   ; never accessed in recorded play
