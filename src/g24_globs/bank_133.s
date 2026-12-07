; Globs -- bank $133, file $266000-$267FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 3072, graphics 0, untouched 5120
.segment "BANK_133"

    .incbin "baserom.bin", $266000, $2000   ; 37% read by CPU
