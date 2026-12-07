; Get it Right -- bank $116, file $22C000-$22DFFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 1065, graphics 0, untouched 7127
.segment "BANK_116"

    .incbin "baserom.bin", $22C000, $2000   ; 13% read by CPU
