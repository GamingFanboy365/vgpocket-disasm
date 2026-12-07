; Go Bang -- bank $171, file $2E2000-$2E3FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 3072, untouched 5120
.segment "BANK_171"

    .incbin "baserom.bin", $2E2000, $2000   ; 37% drawn as graphics
