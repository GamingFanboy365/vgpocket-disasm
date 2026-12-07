; Surfs Up -- bank $1E3, file $3C6000-$3C7FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_1E3"

    .incbin "baserom.bin", $3C6000, $2000   ; never accessed in recorded play
