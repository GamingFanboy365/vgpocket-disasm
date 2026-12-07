; Leap -- bank $098, file $130000-$131FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 8000, untouched 192
.segment "BANK_098"

    .incbin "baserom.bin", $130000, $2000   ; 97% drawn as graphics
