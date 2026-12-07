; Quick Shot -- bank $089, file $112000-$113FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 3264, untouched 4928
.segment "BANK_089"

    .incbin "baserom.bin", $112000, $2000   ; 39% drawn as graphics
