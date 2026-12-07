; Matching Diamonds -- bank $0C0, file $180000-$181FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 8112, untouched 80
.segment "BANK_0C0"

    .incbin "baserom.bin", $180000, $2000   ; 99% drawn as graphics
