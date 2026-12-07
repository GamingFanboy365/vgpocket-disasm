; Get it Right -- bank $116, file $22C000-$22DFFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 1065, graphics 116, untouched 7011
.segment "BANK_116"

    .incbin "baserom.bin", $22C000, $2000   ; 1% drawn as graphics, 13% read by CPU
