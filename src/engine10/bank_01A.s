; Shared engine (10 games) -- bank $01A, file $034000-$035FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 1004, graphics 0, untouched 7188
.segment "BANK_01A"

    .incbin "baserom.bin", $034000, $2000   ; 12% read by CPU
