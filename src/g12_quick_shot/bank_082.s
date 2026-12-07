; Quick Shot -- bank $082, file $104000-$105FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 1216, untouched 6976
.segment "BANK_082"

    .incbin "baserom.bin", $104000, $2000   ; 14% drawn as graphics
