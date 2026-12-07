; Fungi -- bank $022, file $044000-$045FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_022"

    .incbin "baserom.bin", $044000, $2000   ; never accessed in recorded play
