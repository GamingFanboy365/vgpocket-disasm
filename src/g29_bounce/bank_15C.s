; Bounce -- bank $15C, file $2B8000-$2B9FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 2784, untouched 5408
.segment "BANK_15C"

    .incbin "baserom.bin", $2B8000, $2000   ; 33% drawn as graphics
