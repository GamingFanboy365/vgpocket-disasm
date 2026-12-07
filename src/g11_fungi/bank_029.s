; Fungi -- bank $029, file $052000-$053FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_029"

    .incbin "baserom.bin", $052000, $2000   ; never accessed in recorded play
