; Ricochet -- bank $150, file $2A0000-$2A1FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_150"

    .incbin "baserom.bin", $2A0000, $2000   ; never accessed in recorded play
