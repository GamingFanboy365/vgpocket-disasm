; Road Race -- bank $0B1, file $162000-$163FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 7904, untouched 288
.segment "BANK_0B1"

    .incbin "baserom.bin", $162000, $2000   ; 96% drawn as graphics
