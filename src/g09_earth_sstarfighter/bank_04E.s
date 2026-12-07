; Earth'sstarfighter -- bank $04E, file $09C000-$09DFFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 2720, untouched 5472
.segment "BANK_04E"

    .incbin "baserom.bin", $09C000, $2000   ; 33% drawn as graphics
