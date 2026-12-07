; Target Shoot -- bank $194, file $328000-$329FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 4320, untouched 3872
.segment "BANK_194"

    .incbin "baserom.bin", $328000, $2000   ; 52% drawn as graphics
