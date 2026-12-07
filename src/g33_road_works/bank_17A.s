; Road Works -- bank $17A, file $2F4000-$2F5FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_17A"

    .incbin "baserom.bin", $2F4000, $2000   ; never accessed in recorded play
