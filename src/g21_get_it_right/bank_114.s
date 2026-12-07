; Get it Right -- bank $114, file $228000-$229FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 1100, untouched 7092
.segment "BANK_114"

    .incbin "baserom.bin", $228000, $2000   ; 13% drawn as graphics
