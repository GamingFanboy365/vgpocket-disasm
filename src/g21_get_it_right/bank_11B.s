; Get it Right -- bank $11B, file $236000-$237FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_11B"

    .incbin "baserom.bin", $236000, $2000   ; never accessed in recorded play
