; Fire Fight -- bank $070, file $0E0000-$0E1FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 4544, untouched 3648
.segment "BANK_070"

    .incbin "baserom.bin", $0E0000, $2000   ; 55% drawn as graphics
