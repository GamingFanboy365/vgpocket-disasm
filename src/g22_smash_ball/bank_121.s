; Smash Ball -- bank $121, file $242000-$243FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 2048, untouched 6144
.segment "BANK_121"

    .incbin "baserom.bin", $242000, $2000   ; 25% drawn as graphics
