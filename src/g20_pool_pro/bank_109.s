; Pool Pro -- bank $109, file $212000-$213FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 8192, graphics 32, untouched 0
.segment "BANK_109"

    .incbin "baserom.bin", $212000, $2000   ; 0% drawn as graphics, 100% read by CPU
