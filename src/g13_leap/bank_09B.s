; Leap -- bank $09B, file $136000-$137FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_09B"

    .incbin "baserom.bin", $136000, $2000   ; never accessed in recorded play
