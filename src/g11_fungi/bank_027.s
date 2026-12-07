; Fungi -- bank $027, file $04E000-$04FFFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_027"

    .incbin "baserom.bin", $04E000, $2000   ; never accessed in recorded play
