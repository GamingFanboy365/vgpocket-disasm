; Pool Pro -- bank $107, file $20E000-$20FFFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 7520, untouched 672
.segment "BANK_107"

    .incbin "baserom.bin", $20E000, $2000   ; 91% drawn as graphics
