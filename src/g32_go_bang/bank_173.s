; Go Bang -- bank $173, file $2E6000-$2E7FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 3072, graphics 0, untouched 5120
.segment "BANK_173"

    .incbin "baserom.bin", $2E6000, $2000   ; 37% read by CPU
