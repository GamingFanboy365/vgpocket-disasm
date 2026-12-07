; Shared engine (10 games) -- bank $01D, file $03A000-$03BFFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 5120, graphics 0, untouched 3072
.segment "BANK_01D"

    .incbin "baserom.bin", $03A000, $2000   ; 62% read by CPU
