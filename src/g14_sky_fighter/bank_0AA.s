; Sky Fighter -- bank $0AA, file $154000-$155FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_0AA"

    .incbin "baserom.bin", $154000, $2000   ; never accessed in recorded play
