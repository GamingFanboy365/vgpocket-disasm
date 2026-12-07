; Target Shoot -- bank $194, file $328000-$329FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_194"

    .incbin "baserom.bin", $328000, $2000   ; never accessed in recorded play
