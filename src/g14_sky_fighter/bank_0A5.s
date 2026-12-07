; Sky Fighter -- bank $0A5, file $14A000-$14BFFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_0A5"

    .incbin "baserom.bin", $14A000, $2000   ; never accessed in recorded play
