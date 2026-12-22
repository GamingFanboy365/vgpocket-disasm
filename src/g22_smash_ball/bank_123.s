; Smash Ball -- bank $123, file $246000-$247FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 3392, untouched 4800
.segment "BANK_123"

    .incbin "baserom.bin", $246000, $2000   ; 41% drawn as graphics
