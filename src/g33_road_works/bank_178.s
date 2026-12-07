; Road Works -- bank $178, file $2F0000-$2F1FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 6048, untouched 2144
.segment "BANK_178"

    .incbin "baserom.bin", $2F0000, $2000   ; 73% drawn as graphics
