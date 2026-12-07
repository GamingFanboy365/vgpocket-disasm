; Fun Moves -- bank $0F0, file $1E0000-$1E1FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 2, graphics 7808, untouched 384
.segment "BANK_0F0"

    .incbin "baserom.bin", $1E0000, $2000   ; 95% drawn as graphics, 0% read by CPU
