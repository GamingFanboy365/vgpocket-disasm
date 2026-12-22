; Boot menu -- bank $001, file $002000-$003FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 20, graphics 3844, untouched 4332
.segment "BANK_001"

    .incbin "baserom.bin", $002000, $2000   ; 46% drawn as graphics, 0% read by CPU
