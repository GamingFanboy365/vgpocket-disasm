; Ricochet -- bank $152, file $2A4000-$2A5FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_152"

    .incbin "baserom.bin", $2A4000, $2000   ; never accessed in recorded play
