; Road Works -- bank $17A, file $2F4000-$2F5FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 800, untouched 7392
.segment "BANK_17A"

    .incbin "baserom.bin", $2F4000, $2000   ; 9% drawn as graphics
