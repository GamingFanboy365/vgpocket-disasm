; Get it Right -- bank $116, file $22C000-$22DFFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 2094, graphics 116, untouched 6006
.segment "BANK_116"

    .incbin "baserom.bin", $22C000, $2000   ; 1% drawn as graphics, 25% read by CPU
