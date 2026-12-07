; Get it Right -- bank $119, file $232000-$233FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_119"

    .incbin "baserom.bin", $232000, $2000   ; never accessed in recorded play
