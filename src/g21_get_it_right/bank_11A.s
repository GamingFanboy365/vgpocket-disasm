; Get it Right -- bank $11A, file $234000-$235FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 4024, untouched 4168
.segment "BANK_11A"

    .incbin "baserom.bin", $234000, $2000   ; 49% drawn as graphics
