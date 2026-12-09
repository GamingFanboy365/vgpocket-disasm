; Fire Fight -- bank $06E, file $0DC000-$0DDFFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 4256, untouched 3936
.segment "BANK_06E"

    .incbin "baserom.bin", $0DC000, $2000   ; 51% drawn as graphics
