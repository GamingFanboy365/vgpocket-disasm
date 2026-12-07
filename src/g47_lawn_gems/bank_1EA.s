; Lawn Gems -- bank $1EA, file $3D4000-$3D5FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_1EA"

    .incbin "baserom.bin", $3D4000, $2000   ; never accessed in recorded play
