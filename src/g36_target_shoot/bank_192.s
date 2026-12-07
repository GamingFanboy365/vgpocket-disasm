; Target Shoot -- bank $192, file $324000-$325FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 6976, untouched 1216
.segment "BANK_192"

    .incbin "baserom.bin", $324000, $2000   ; 85% drawn as graphics
