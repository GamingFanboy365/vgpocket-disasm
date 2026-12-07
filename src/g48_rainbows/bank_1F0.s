; Rainbows -- bank $1F0, file $3E0000-$3E1FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 6144, untouched 2048
.segment "BANK_1F0"

    .incbin "baserom.bin", $3E0000, $2000   ; 75% drawn as graphics
