; Go Bang -- bank $170, file $2E0000-$2E1FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 4, graphics 8032, untouched 160
.segment "BANK_170"

    .incbin "baserom.bin", $2E0000, $2000   ; 98% drawn as graphics, 0% read by CPU
