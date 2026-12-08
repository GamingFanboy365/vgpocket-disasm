; Ricochet -- bank $152, file $2A4000-$2A5FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 1188, untouched 7004
.segment "BANK_152"

    .incbin "baserom.bin", $2A4000, $2000   ; 14% drawn as graphics
