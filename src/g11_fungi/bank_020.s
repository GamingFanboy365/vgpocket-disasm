; Fungi -- bank $020, file $040000-$041FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 64, untouched 8128
.segment "BANK_020"

    .incbin "baserom.bin", $040000, $2000   ; 0% drawn as graphics
