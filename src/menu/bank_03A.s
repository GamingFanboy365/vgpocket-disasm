; Boot menu -- bank $03A, file $074000-$075FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_03A"

    .incbin "baserom.bin", $074000, $2000   ; never accessed in recorded play
