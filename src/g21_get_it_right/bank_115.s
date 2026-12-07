; Get it Right -- bank $115, file $22A000-$22BFFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_115"

    .incbin "baserom.bin", $22A000, $2000   ; never accessed in recorded play
