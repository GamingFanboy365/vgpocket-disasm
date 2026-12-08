; Road Race -- bank $0B9, file $172000-$173FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 6414, graphics 832, untouched 946
.segment "BANK_0B9"

    .incbin "baserom.bin", $172000, $2000   ; 10% drawn as graphics, 78% read by CPU
