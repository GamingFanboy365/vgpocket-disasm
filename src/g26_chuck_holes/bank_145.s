; Chuck Holes -- bank $145, file $28A000-$28BFFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 2912, untouched 5280
.segment "BANK_145"

    .incbin "baserom.bin", $28A000, $2000   ; 35% drawn as graphics
