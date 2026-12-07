; Go Bang -- bank $172, file $2E4000-$2E5FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 3616, untouched 4576
.segment "BANK_172"

    .incbin "baserom.bin", $2E4000, $2000   ; 44% drawn as graphics
