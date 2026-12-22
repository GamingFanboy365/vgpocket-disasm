; Dragon's Tail -- bank $198, file $330000-$331FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 1856, untouched 6336
.segment "BANK_198"

    .incbin "baserom.bin", $330000, $2000   ; 22% drawn as graphics
