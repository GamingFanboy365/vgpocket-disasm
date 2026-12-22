; Leap -- bank $09C, file $138000-$139FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 5120, untouched 3072
.segment "BANK_09C"

    .incbin "baserom.bin", $138000, $2000   ; 62% drawn as graphics
