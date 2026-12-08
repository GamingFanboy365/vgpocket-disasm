; Chuck Holes -- bank $145, file $28A000-$28BFFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 3296, untouched 4896
.segment "BANK_145"

    .incbin "baserom.bin", $28A000, $2000   ; 40% drawn as graphics
