; Ricochet -- bank $151, file $2A2000-$2A3FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_151"

    .incbin "baserom.bin", $2A2000, $2000   ; never accessed in recorded play
