; Lawn Gems -- bank $1EC, file $3D8000-$3D9FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 5446, graphics 0, untouched 2746
.segment "BANK_1EC"

    .incbin "baserom.bin", $3D8000, $2000   ; 66% read by CPU
