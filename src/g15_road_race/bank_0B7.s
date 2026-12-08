; Road Race -- bank $0B7, file $16E000-$16FFFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 6368, untouched 1824
.segment "BANK_0B7"

    .incbin "baserom.bin", $16E000, $2000   ; 77% drawn as graphics
