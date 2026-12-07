; Patch'n Go -- bank $169, file $2D2000-$2D3FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_169"

    .incbin "baserom.bin", $2D2000, $2000   ; never accessed in recorded play
