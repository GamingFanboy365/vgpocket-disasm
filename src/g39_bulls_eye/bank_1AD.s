; Bulls-eye -- bank $1AD, file $35A000-$35BFFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_1AD"

    .incbin "baserom.bin", $35A000, $2000   ; never accessed in recorded play
