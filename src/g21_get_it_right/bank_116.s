; Get it Right -- bank $116, file $22C000-$22DFFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 6499, graphics 132, untouched 1693
.segment "BANK_116"

    .incbin "baserom.bin", $22C000, $2000   ; 1% drawn as graphics, 79% read by CPU
