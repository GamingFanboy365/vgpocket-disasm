; Road Race -- bank $0B3, file $166000-$167FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_0B3"

    .incbin "baserom.bin", $166000, $2000   ; never accessed in recorded play
