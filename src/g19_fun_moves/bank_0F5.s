; Fun Moves -- bank $0F5, file $1EA000-$1EBFFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 3780, untouched 4412
.segment "BANK_0F5"

    .incbin "baserom.bin", $1EA000, $2000   ; 46% drawn as graphics
