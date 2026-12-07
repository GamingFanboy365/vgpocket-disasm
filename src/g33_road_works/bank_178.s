; Road Works -- bank $178, file $2F0000-$2F1FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_178"

    .incbin "baserom.bin", $2F0000, $2000   ; never accessed in recorded play
