; Space Shooter -- bank $149, file $292000-$293FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 1216, untouched 6976
.segment "BANK_149"

    .incbin "baserom.bin", $292000, $2000   ; 14% drawn as graphics
