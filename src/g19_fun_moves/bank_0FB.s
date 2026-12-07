; Fun Moves -- bank $0FB, file $1F6000-$1F7FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 951, graphics 0, untouched 7241
.segment "BANK_0FB"

    .incbin "baserom.bin", $1F6000, $2000   ; 11% read by CPU
