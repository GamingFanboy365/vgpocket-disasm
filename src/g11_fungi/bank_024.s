; Fungi -- bank $024, file $048000-$049FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 2208, untouched 5984
.segment "BANK_024"

    .incbin "baserom.bin", $048000, $2000   ; 26% drawn as graphics
