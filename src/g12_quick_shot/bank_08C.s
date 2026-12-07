; Quick Shot -- bank $08C, file $118000-$119FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 8192, graphics 0, untouched 0
.segment "BANK_08C"

    .incbin "baserom.bin", $118000, $2000   ; 100% read by CPU
