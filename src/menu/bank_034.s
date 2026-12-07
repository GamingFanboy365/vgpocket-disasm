; Boot menu -- bank $034, file $068000-$069FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_034"

    .incbin "baserom.bin", $068000, $2000   ; never accessed in recorded play
