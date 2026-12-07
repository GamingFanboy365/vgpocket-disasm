; Chuck Holes -- bank $144, file $288000-$289FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 2880, untouched 5312
.segment "BANK_144"

    .incbin "baserom.bin", $288000, $2000   ; 35% drawn as graphics
