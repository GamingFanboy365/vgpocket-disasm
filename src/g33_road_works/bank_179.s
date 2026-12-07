; Road Works -- bank $179, file $2F2000-$2F3FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_179"

    .incbin "baserom.bin", $2F2000, $2000   ; never accessed in recorded play
