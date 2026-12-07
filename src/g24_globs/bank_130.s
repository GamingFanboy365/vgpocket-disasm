; Globs -- bank $130, file $260000-$261FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_130"

    .incbin "baserom.bin", $260000, $2000   ; never accessed in recorded play
