; Quick Shot -- bank $08C, file $118000-$119FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 4096, graphics 0, untouched 4096
.segment "BANK_08C"

    .incbin "baserom.bin", $118000, $2000   ; 50% read by CPU
