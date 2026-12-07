; Get it Right -- bank $111, file $222000-$223FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_111"

    .incbin "baserom.bin", $222000, $2000   ; never accessed in recorded play
