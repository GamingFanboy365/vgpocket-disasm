; Road Race -- bank $0B5, file $16A000-$16BFFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_0B5"

    .incbin "baserom.bin", $16A000, $2000   ; never accessed in recorded play
