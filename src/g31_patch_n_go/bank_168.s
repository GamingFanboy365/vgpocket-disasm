; Patch'n Go -- bank $168, file $2D0000-$2D1FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_168"

    .incbin "baserom.bin", $2D0000, $2000   ; never accessed in recorded play
