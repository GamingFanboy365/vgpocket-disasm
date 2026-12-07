; Paint -- bank $1C2, file $384000-$385FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_1C2"

    .incbin "baserom.bin", $384000, $2000   ; never accessed in recorded play
