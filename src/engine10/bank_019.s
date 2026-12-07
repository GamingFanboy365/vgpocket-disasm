; Shared engine (10 games) -- bank $019, file $032000-$033FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_019"

    .incbin "baserom.bin", $032000, $2000   ; never accessed in recorded play
