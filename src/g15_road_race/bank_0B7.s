; Road Race -- bank $0B7, file $16E000-$16FFFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_0B7"

    .incbin "baserom.bin", $16E000, $2000   ; never accessed in recorded play
