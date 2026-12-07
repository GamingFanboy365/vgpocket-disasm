; Fungi -- bank $023, file $046000-$047FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_023"

    .incbin "baserom.bin", $046000, $2000   ; never accessed in recorded play
