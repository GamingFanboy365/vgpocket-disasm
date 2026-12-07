; Leap -- bank $09C, file $138000-$139FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_09C"

    .incbin "baserom.bin", $138000, $2000   ; never accessed in recorded play
