; Flying Fish -- bank $1A2, file $344000-$345FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_1A2"

    .incbin "baserom.bin", $344000, $2000   ; never accessed in recorded play
