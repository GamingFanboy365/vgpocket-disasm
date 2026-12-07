; Get it Right -- bank $112, file $224000-$225FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_112"

    .incbin "baserom.bin", $224000, $2000   ; never accessed in recorded play
