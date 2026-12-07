; Globs -- bank $134, file $268000-$269FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 185, graphics 0, untouched 8007
.segment "BANK_134"

    .incbin "baserom.bin", $268000, $2000   ; 2% read by CPU
