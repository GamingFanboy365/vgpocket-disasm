; Earth'sstarfighter -- bank $050, file $0A0000-$0A1FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_050"

    .incbin "baserom.bin", $0A0000, $2000   ; never accessed in recorded play
