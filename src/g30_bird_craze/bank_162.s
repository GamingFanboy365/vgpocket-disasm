; Bird Craze -- bank $162, file $2C4000-$2C5FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_162"

    .incbin "baserom.bin", $2C4000, $2000   ; never accessed in recorded play
