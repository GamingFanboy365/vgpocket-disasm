; Rainbows -- bank $1F4, file $3E8000-$3E9FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_1F4"

; data region $3E8000-$3E8000 (unused): bank 1F4 $8000: bank number byte ($04, the bank's index in the module; banks 1F6 and 1F7 hold $06 and $07 the same way, as in Bird Craze and Fungi); no instruction or recording reads it
    .incbin "baserom.bin", $3E8000, $2000   ; never accessed in recorded play
