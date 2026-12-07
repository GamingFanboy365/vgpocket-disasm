; Smash Ball -- bank $122, file $244000-$245FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_122"

    .incbin "baserom.bin", $244000, $2000   ; never accessed in recorded play
