; Sky Mission -- bank $1DB, file $3B6000-$3B7FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 3072, graphics 0, untouched 5120
.segment "BANK_1DB"

    .incbin "baserom.bin", $3B6000, $2000   ; 37% read by CPU
