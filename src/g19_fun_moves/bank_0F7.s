; Fun Moves -- bank $0F7, file $1EE000-$1EFFFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 7168, graphics 0, untouched 1024
.segment "BANK_0F7"

    .incbin "baserom.bin", $1EE000, $2000   ; 87% read by CPU
