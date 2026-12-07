; Target Shoot -- bank $192, file $324000-$325FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_192"

    .incbin "baserom.bin", $324000, $2000   ; never accessed in recorded play
