; Free Throws -- bank $139, file $272000-$273FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 1024, graphics 0, untouched 7168
.segment "BANK_139"

    .incbin "baserom.bin", $272000, $2000   ; 12% read by CPU
