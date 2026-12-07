; Globs -- bank $131, file $262000-$263FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 6688, untouched 1504
.segment "BANK_131"

    .incbin "baserom.bin", $262000, $2000   ; 81% drawn as graphics
