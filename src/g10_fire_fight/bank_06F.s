; Fire Fight -- bank $06F, file $0DE000-$0DFFFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 3520, untouched 4672
.segment "BANK_06F"

    .incbin "baserom.bin", $0DE000, $2000   ; 42% drawn as graphics
