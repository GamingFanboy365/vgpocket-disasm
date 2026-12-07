; Chuck Holes -- bank $142, file $284000-$285FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_142"

    .incbin "baserom.bin", $284000, $2000   ; never accessed in recorded play
