; Road Race -- bank $0B1, file $162000-$163FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_0B1"

    .incbin "baserom.bin", $162000, $2000   ; never accessed in recorded play
