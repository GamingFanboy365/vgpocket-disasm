; Smash Ball -- bank $125, file $24A000-$24BFFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 3899, graphics 0, untouched 4293
.segment "BANK_125"

    .incbin "baserom.bin", $24A000, $2000   ; 47% read by CPU
