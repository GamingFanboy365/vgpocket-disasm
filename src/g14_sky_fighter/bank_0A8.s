; Sky Fighter -- bank $0A8, file $150000-$151FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_0A8"

    .incbin "baserom.bin", $150000, $2000   ; never accessed in recorded play
