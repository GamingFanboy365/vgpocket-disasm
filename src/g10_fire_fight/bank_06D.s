; Fire Fight -- bank $06D, file $0DA000-$0DBFFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_06D"

    .incbin "baserom.bin", $0DA000, $2000   ; never accessed in recorded play
