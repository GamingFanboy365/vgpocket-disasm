; Go Bang -- bank $174, file $2E8000-$2E9FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 2208, untouched 5984
.segment "BANK_174"

    .incbin "baserom.bin", $2E8000, $2000   ; 26% drawn as graphics
