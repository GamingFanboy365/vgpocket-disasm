; Earth'sstarfighter -- bank $045, file $08A000-$08BFFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 4352, untouched 3840
.segment "BANK_045"

    .incbin "baserom.bin", $08A000, $2000   ; 53% drawn as graphics
