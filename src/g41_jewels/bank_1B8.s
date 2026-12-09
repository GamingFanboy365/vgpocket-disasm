; Jewels -- bank $1B8, file $370000-$371FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 20, graphics 7904, untouched 285
.segment "BANK_1B8"

    .incbin "baserom.bin", $370000, $2000   ; 96% drawn as graphics, 0% read by CPU
