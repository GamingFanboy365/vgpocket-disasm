; Quick Shot -- bank $087, file $10E000-$10FFFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 2944, untouched 5248
.segment "BANK_087"

    .incbin "baserom.bin", $10E000, $2000   ; 35% drawn as graphics
