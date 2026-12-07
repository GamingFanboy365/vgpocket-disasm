; Lawn Gems -- bank $1E9, file $3D2000-$3D3FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_1E9"

    .incbin "baserom.bin", $3D2000, $2000   ; never accessed in recorded play
