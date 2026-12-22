; Quick Shot -- bank $087, file $10E000-$10FFFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 4320, untouched 3872
.segment "BANK_087"

    .incbin "baserom.bin", $10E000, $2000   ; 52% drawn as graphics
