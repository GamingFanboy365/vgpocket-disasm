; Free Throws -- bank $13C, file $278000-$279FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 1478, graphics 5600, untouched 1114
.segment "BANK_13C"

    .incbin "baserom.bin", $278000, $2000   ; 68% drawn as graphics, 18% read by CPU
