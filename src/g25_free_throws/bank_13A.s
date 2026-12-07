; Free Throws -- bank $13A, file $274000-$275FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_13A"

    .incbin "baserom.bin", $274000, $2000   ; never accessed in recorded play
