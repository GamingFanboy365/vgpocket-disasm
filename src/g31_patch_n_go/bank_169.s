; Patch'n Go -- bank $169, file $2D2000-$2D3FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 7264, untouched 928
.segment "BANK_169"

    .incbin "baserom.bin", $2D2000, $2000   ; 88% drawn as graphics
