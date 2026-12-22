; Road Works -- bank $17A, file $2F4000-$2F5FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 1312, untouched 6880
.segment "BANK_17A"

    .incbin "baserom.bin", $2F4000, $2000   ; 16% drawn as graphics
