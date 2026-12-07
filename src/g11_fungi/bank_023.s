; Fungi -- bank $023, file $046000-$047FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 32, untouched 8160
.segment "BANK_023"

    .incbin "baserom.bin", $046000, $2000   ; 0% drawn as graphics
