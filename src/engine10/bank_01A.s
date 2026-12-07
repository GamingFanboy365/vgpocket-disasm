; Shared engine (10 games) -- bank $01A, file $034000-$035FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_01A"

    .incbin "baserom.bin", $034000, $2000   ; never accessed in recorded play
