; Leap -- bank $091, file $122000-$123FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 1024, graphics 0, untouched 7168
.segment "BANK_091"

    .incbin "baserom.bin", $122000, $2000   ; 12% read by CPU
