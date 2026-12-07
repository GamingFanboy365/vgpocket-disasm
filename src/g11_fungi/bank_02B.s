; Fungi -- bank $02B, file $056000-$057FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 32, untouched 8160
.segment "BANK_02B"

    .incbin "baserom.bin", $056000, $2000   ; 0% drawn as graphics
