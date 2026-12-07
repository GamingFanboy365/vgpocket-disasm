; Free Throws -- bank $138, file $270000-$271FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 7936, untouched 256
.segment "BANK_138"

    .incbin "baserom.bin", $270000, $2000   ; 96% drawn as graphics
