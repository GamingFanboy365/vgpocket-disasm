; Chuck Holes -- bank $144, file $288000-$289FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_144"

    .incbin "baserom.bin", $288000, $2000   ; never accessed in recorded play
