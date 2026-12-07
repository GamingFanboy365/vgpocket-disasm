; Get it Right -- bank $113, file $226000-$227FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_113"

    .incbin "baserom.bin", $226000, $2000   ; never accessed in recorded play
