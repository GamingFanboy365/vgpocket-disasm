; Flying Fish -- bank $1A3, file $346000-$347FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_1A3"

    .incbin "baserom.bin", $346000, $2000   ; never accessed in recorded play
