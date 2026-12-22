; Get it Right -- bank $118, file $230000-$231FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 8160, untouched 32
.segment "BANK_118"

    .incbin "baserom.bin", $230000, $2000   ; 99% drawn as graphics
