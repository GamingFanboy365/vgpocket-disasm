; Shared engine (10 games) -- bank $010, file $020000-$021FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 4200, graphics 28, untouched 3964
.segment "BANK_010"

    .incbin "baserom.bin", $020000, $2000   ; 0% drawn as graphics, 51% read by CPU
