; Earth'sstarfighter -- bank $04A, file $094000-$095FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 995, untouched 7197
.segment "BANK_04A"

    .incbin "baserom.bin", $094000, $2000   ; 12% drawn as graphics
