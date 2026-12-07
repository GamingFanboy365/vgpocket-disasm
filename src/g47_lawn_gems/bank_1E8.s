; Lawn Gems -- bank $1E8, file $3D0000-$3D1FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 1248, untouched 6944
.segment "BANK_1E8"

    .incbin "baserom.bin", $3D0000, $2000   ; 15% drawn as graphics
