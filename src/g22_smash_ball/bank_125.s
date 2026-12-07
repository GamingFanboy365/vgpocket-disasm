; Smash Ball -- bank $125, file $24A000-$24BFFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 4036, graphics 0, untouched 4156
.segment "BANK_125"

    .incbin "baserom.bin", $24A000, $2000   ; 49% read by CPU
