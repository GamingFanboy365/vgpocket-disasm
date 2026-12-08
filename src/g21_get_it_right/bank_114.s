; Get it Right -- bank $114, file $228000-$229FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 6784, untouched 1408
.segment "BANK_114"

    .incbin "baserom.bin", $228000, $2000   ; 82% drawn as graphics
