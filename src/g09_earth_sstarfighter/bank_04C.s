; Earth'sstarfighter -- bank $04C, file $098000-$099FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_04C"

    .incbin "baserom.bin", $098000, $2000   ; never accessed in recorded play
