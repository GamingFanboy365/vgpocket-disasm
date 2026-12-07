; Leap -- bank $093, file $126000-$127FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 224, graphics 0, untouched 7968
.segment "BANK_093"

    .incbin "baserom.bin", $126000, $2000   ; 2% read by CPU
