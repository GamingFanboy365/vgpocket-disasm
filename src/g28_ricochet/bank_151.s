; Ricochet -- bank $151, file $2A2000-$2A3FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 2528, untouched 5664
.segment "BANK_151"

    .incbin "baserom.bin", $2A2000, $2000   ; 30% drawn as graphics
