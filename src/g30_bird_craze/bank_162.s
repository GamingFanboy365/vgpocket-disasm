; Bird Craze -- bank $162, file $2C4000-$2C5FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 2688, untouched 5504
.segment "BANK_162"

    .incbin "baserom.bin", $2C4000, $2000   ; 32% drawn as graphics
