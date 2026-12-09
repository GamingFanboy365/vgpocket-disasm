; Lawn Gems -- bank $1EC, file $3D8000-$3D9FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 5681, graphics 0, untouched 2511
.segment "BANK_1EC"

    .incbin "baserom.bin", $3D8000, $2000   ; 69% read by CPU
