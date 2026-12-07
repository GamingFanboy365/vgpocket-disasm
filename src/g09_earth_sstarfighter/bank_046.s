; Earth'sstarfighter -- bank $046, file $08C000-$08DFFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_046"

    .incbin "baserom.bin", $08C000, $2000   ; never accessed in recorded play
