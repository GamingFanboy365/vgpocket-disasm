; Matching Diamonds -- bank $0C1, file $182000-$183FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_0C1"

    .incbin "baserom.bin", $182000, $2000   ; never accessed in recorded play
