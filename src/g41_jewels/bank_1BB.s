; Jewels -- bank $1BB, file $376000-$377FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_1BB"

    .incbin "baserom.bin", $376000, $2000   ; never accessed in recorded play
