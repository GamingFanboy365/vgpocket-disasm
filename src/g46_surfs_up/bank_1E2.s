; Surfs Up -- bank $1E2, file $3C4000-$3C5FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_1E2"

    .incbin "baserom.bin", $3C4000, $2000   ; never accessed in recorded play
