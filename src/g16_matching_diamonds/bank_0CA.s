; Matching Diamonds -- bank $0CA, file $194000-$195FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_0CA"

    .incbin "baserom.bin", $194000, $2000   ; never accessed in recorded play
