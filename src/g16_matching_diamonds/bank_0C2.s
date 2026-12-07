; Matching Diamonds -- bank $0C2, file $184000-$185FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 7936, untouched 256
.segment "BANK_0C2"

    .incbin "baserom.bin", $184000, $2000   ; 96% drawn as graphics
