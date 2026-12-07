; Dragon's Tail -- bank $198, file $330000-$331FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_198"

    .incbin "baserom.bin", $330000, $2000   ; never accessed in recorded play
