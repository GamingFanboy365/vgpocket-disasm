; Sub Hunter -- bank $1FC, file $3F8000-$3F9FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 8192, graphics 0, untouched 0
.segment "BANK_1FC"

    .incbin "baserom.bin", $3F8000, $2000   ; 100% read by CPU
