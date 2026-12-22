; Leap -- bank $090, file $120000-$121FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 3684, untouched 4508
.segment "BANK_090"

    .incbin "baserom.bin", $120000, $2000   ; 44% drawn as graphics
