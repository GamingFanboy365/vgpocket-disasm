; Jewels -- bank $1B8, file $370000-$371FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_1B8"

    .incbin "baserom.bin", $370000, $2000   ; never accessed in recorded play
