; Jewels -- bank $1B9, file $372000-$373FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 10, graphics 6560, untouched 1632
.segment "BANK_1B9"

    .incbin "baserom.bin", $372000, $2000   ; 80% drawn as graphics, 0% read by CPU
