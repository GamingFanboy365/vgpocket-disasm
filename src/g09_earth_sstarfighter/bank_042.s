; Earth'sstarfighter -- bank $042, file $084000-$085FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 6414, graphics 0, untouched 1778
.segment "BANK_042"

    .incbin "baserom.bin", $084000, $2000   ; 78% read by CPU
