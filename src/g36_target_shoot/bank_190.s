; Target Shoot -- bank $190, file $320000-$321FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_190"

    .incbin "baserom.bin", $320000, $2000   ; never accessed in recorded play
