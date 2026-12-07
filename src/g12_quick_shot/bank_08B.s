; Quick Shot -- bank $08B, file $116000-$117FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_08B"

    .incbin "baserom.bin", $116000, $2000   ; never accessed in recorded play
