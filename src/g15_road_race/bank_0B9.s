; Road Race -- bank $0B9, file $172000-$173FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 192, untouched 8000
.segment "BANK_0B9"

    .incbin "baserom.bin", $172000, $2000   ; 2% drawn as graphics
