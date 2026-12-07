; Earth'sstarfighter -- bank $043, file $086000-$087FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 1110, graphics 0, untouched 7082
.segment "BANK_043"

    .incbin "baserom.bin", $086000, $2000   ; 13% read by CPU
