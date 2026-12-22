; Get it Right -- bank $11A, file $234000-$235FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 4888, untouched 3304
.segment "BANK_11A"

    .incbin "baserom.bin", $234000, $2000   ; 59% drawn as graphics
