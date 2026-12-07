; Sky Fighter -- bank $0A4, file $148000-$149FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 4580, untouched 3612
.segment "BANK_0A4"

    .incbin "baserom.bin", $148000, $2000   ; 55% drawn as graphics
