; Leap -- bank $096, file $12C000-$12DFFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 1584, graphics 0, untouched 6608
.segment "BANK_096"

    .incbin "baserom.bin", $12C000, $2000   ; 19% read by CPU
