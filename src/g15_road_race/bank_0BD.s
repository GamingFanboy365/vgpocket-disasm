; Road Race -- bank $0BD, file $17A000-$17BFFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 466, graphics 16, untouched 7721
.segment "BANK_0BD"

    .incbin "baserom.bin", $17A000, $2000   ; 0% drawn as graphics, 5% read by CPU
