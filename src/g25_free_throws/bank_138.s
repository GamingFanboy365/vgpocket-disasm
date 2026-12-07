; Free Throws -- bank $138, file $270000-$271FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_138"

    .incbin "baserom.bin", $270000, $2000   ; never accessed in recorded play
