; Dragon's Tail -- bank $199, file $332000-$333FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_199"

    .incbin "baserom.bin", $332000, $2000   ; never accessed in recorded play
