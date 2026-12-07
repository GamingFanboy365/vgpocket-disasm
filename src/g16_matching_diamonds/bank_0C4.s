; Matching Diamonds -- bank $0C4, file $188000-$189FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 2368, untouched 5824
.segment "BANK_0C4"

    .incbin "baserom.bin", $188000, $2000   ; 28% drawn as graphics
