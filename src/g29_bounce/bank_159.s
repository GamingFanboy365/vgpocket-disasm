; Bounce -- bank $159, file $2B2000-$2B3FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_159"

    .incbin "baserom.bin", $2B2000, $2000   ; never accessed in recorded play
