; Quick Shot -- bank $085, file $10A000-$10BFFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_085"

    .incbin "baserom.bin", $10A000, $2000   ; never accessed in recorded play
