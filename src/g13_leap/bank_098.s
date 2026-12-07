; Leap -- bank $098, file $130000-$131FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_098"

    .incbin "baserom.bin", $130000, $2000   ; never accessed in recorded play
