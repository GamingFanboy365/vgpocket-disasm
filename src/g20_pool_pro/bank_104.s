; Pool Pro -- bank $104, file $208000-$209FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_104"

    .incbin "baserom.bin", $208000, $2000   ; never accessed in recorded play
