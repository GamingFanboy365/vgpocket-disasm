; Matching Diamonds -- bank $0C0, file $180000-$181FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 132, untouched 8060
.segment "BANK_0C0"

    .incbin "baserom.bin", $180000, $2000   ; 1% drawn as graphics
