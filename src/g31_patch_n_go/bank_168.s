; Patch'n Go -- bank $168, file $2D0000-$2D1FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 7552, untouched 640
.segment "BANK_168"

    .incbin "baserom.bin", $2D0000, $2000   ; 92% drawn as graphics
