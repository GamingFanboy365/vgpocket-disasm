; Pool Pro -- bank $109, file $212000-$213FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 7168, graphics 32, untouched 1024
.segment "BANK_109"

    .incbin "baserom.bin", $212000, $2000   ; 0% drawn as graphics, 87% read by CPU
