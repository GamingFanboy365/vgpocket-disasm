; Grow and Mow -- bank $1B4, file $368000-$369FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_1B4"

    .incbin "baserom.bin", $368000, $2000   ; never accessed in recorded play
