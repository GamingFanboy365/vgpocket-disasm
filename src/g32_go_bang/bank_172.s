; Go Bang -- bank $172, file $2E4000-$2E5FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_172"

    .incbin "baserom.bin", $2E4000, $2000   ; never accessed in recorded play
