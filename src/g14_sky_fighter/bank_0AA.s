; Sky Fighter -- bank $0AA, file $154000-$155FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 768, untouched 7424
.segment "BANK_0AA"

    .incbin "baserom.bin", $154000, $2000   ; 9% drawn as graphics
