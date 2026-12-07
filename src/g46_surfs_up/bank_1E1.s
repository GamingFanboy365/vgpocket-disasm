; Surfs Up -- bank $1E1, file $3C2000-$3C3FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 2049, graphics 64, untouched 6079
.segment "BANK_1E1"

    .incbin "baserom.bin", $3C2000, $2000   ; 0% drawn as graphics, 25% read by CPU
