; Quick Shot -- bank $082, file $104000-$105FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_082"

    .incbin "baserom.bin", $104000, $2000   ; never accessed in recorded play
