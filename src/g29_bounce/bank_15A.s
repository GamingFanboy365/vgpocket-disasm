; Bounce -- bank $15A, file $2B4000-$2B5FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_15A"

    .incbin "baserom.bin", $2B4000, $2000   ; never accessed in recorded play
