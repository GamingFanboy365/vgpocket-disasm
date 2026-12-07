; Jewels -- bank $1B9, file $372000-$373FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_1B9"

    .incbin "baserom.bin", $372000, $2000   ; never accessed in recorded play
