; Go Bang -- bank $174, file $2E8000-$2E9FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_174"

    .incbin "baserom.bin", $2E8000, $2000   ; never accessed in recorded play
