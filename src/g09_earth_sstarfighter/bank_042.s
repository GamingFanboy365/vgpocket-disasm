; Earth'sstarfighter -- bank $042, file $084000-$085FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 3065, graphics 0, untouched 5127
.segment "BANK_042"

    .incbin "baserom.bin", $084000, $2000   ; 37% read by CPU
