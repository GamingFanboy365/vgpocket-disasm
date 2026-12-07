; Get it Right -- bank $110, file $220000-$221FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_110"

    .incbin "baserom.bin", $220000, $2000   ; never accessed in recorded play
