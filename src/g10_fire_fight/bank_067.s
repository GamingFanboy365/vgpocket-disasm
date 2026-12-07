; Fire Fight -- bank $067, file $0CE000-$0CFFFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 7072, untouched 1120
.segment "BANK_067"

    .incbin "baserom.bin", $0CE000, $2000   ; 86% drawn as graphics
