; Quick Shot -- bank $08A, file $114000-$115FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 4128, untouched 4064
.segment "BANK_08A"

    .incbin "baserom.bin", $114000, $2000   ; 50% drawn as graphics
