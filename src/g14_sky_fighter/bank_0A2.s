; Sky Fighter -- bank $0A2, file $144000-$145FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_0A2"

    .incbin "baserom.bin", $144000, $2000   ; never accessed in recorded play
