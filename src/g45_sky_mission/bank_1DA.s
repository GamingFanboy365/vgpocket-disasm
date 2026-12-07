; Sky Mission -- bank $1DA, file $3B4000-$3B5FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_1DA"

    .incbin "baserom.bin", $3B4000, $2000   ; never accessed in recorded play
