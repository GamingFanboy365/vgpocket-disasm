; Globs -- bank $132, file $264000-$265FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_132"

    .incbin "baserom.bin", $264000, $2000   ; never accessed in recorded play
