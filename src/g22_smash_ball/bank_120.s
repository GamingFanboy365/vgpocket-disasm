; Smash Ball -- bank $120, file $240000-$241FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 4832, untouched 3360
.segment "BANK_120"

    .incbin "baserom.bin", $240000, $2000   ; 58% drawn as graphics
