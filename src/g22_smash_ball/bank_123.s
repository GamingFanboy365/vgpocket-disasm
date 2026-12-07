; Smash Ball -- bank $123, file $246000-$247FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 2240, untouched 5952
.segment "BANK_123"

    .incbin "baserom.bin", $246000, $2000   ; 27% drawn as graphics
