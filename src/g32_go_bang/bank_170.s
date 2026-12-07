; Go Bang -- bank $170, file $2E0000-$2E1FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_170"

    .incbin "baserom.bin", $2E0000, $2000   ; never accessed in recorded play
