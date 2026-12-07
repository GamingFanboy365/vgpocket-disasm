; Matching Diamonds -- bank $0C9, file $192000-$193FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 3072, graphics 0, untouched 5120
.segment "BANK_0C9"

    .incbin "baserom.bin", $192000, $2000   ; 37% read by CPU
