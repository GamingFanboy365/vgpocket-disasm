; Road Race -- bank $0B2, file $164000-$165FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_0B2"

    .incbin "baserom.bin", $164000, $2000   ; never accessed in recorded play
