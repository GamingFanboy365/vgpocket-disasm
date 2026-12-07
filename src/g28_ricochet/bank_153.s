; Ricochet -- bank $153, file $2A6000-$2A7FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 4096, graphics 0, untouched 4096
.segment "BANK_153"

    .incbin "baserom.bin", $2A6000, $2000   ; 50% read by CPU
