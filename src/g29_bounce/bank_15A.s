; Bounce -- bank $15A, file $2B4000-$2B5FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 2528, untouched 5664
.segment "BANK_15A"

    .incbin "baserom.bin", $2B4000, $2000   ; 30% drawn as graphics
