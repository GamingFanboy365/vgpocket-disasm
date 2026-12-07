; Leap -- bank $090, file $120000-$121FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 3584, untouched 4608
.segment "BANK_090"

    .incbin "baserom.bin", $120000, $2000   ; 43% drawn as graphics
