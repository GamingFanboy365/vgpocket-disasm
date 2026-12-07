; Space Shooter -- bank $148, file $290000-$291FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_148"

    .incbin "baserom.bin", $290000, $2000   ; never accessed in recorded play
