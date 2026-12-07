; Sky Fighter -- bank $0A7, file $14E000-$14FFFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_0A7"

    .incbin "baserom.bin", $14E000, $2000   ; never accessed in recorded play
