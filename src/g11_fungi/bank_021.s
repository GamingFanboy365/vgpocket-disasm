; Fungi -- bank $021, file $042000-$043FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_021"

    .incbin "baserom.bin", $042000, $2000   ; never accessed in recorded play
