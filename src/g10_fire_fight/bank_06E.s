; Fire Fight -- bank $06E, file $0DC000-$0DDFFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 4192, untouched 4000
.segment "BANK_06E"

    .incbin "baserom.bin", $0DC000, $2000   ; 51% drawn as graphics
