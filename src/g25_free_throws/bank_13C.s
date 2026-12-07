; Free Throws -- bank $13C, file $278000-$279FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 1460, graphics 0, untouched 6732
.segment "BANK_13C"

    .incbin "baserom.bin", $278000, $2000   ; 17% read by CPU
