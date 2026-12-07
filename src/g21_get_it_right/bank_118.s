; Get it Right -- bank $118, file $230000-$231FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_118"

    .incbin "baserom.bin", $230000, $2000   ; never accessed in recorded play
