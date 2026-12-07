; Shared engine (10 games) -- bank $01B, file $036000-$037FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_01B"

    .incbin "baserom.bin", $036000, $2000   ; never accessed in recorded play
