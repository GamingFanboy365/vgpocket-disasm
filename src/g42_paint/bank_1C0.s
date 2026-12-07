; Paint -- bank $1C0, file $380000-$381FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 1181, graphics 64, untouched 6947
.segment "BANK_1C0"

    .incbin "baserom.bin", $380000, $2000   ; 0% drawn as graphics, 14% read by CPU
