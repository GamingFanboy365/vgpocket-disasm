; Matching Diamonds -- bank $0C2, file $184000-$185FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_0C2"

    .incbin "baserom.bin", $184000, $2000   ; never accessed in recorded play
