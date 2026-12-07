; Boot menu -- bank $03B, file $076000-$077FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 4096, graphics 0, untouched 4096
.segment "BANK_03B"

    .incbin "baserom.bin", $076000, $2000   ; 50% read by CPU
