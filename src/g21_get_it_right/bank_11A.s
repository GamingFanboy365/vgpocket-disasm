; Get it Right -- bank $11A, file $234000-$235FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_11A"

    .incbin "baserom.bin", $234000, $2000   ; never accessed in recorded play
