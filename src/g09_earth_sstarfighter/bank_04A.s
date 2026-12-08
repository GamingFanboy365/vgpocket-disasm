; Earth'sstarfighter -- bank $04A, file $094000-$095FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 4945, graphics 2845, untouched 2872
.segment "BANK_04A"

    .incbin "baserom.bin", $094000, $2000   ; 34% drawn as graphics, 60% read by CPU
