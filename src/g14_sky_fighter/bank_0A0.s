; Sky Fighter -- bank $0A0, file $140000-$141FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 4946, untouched 3246
.segment "BANK_0A0"

    .incbin "baserom.bin", $140000, $2000   ; 60% drawn as graphics
