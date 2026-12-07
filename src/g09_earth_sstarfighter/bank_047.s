; Earth'sstarfighter -- bank $047, file $08E000-$08FFFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_047"

    .incbin "baserom.bin", $08E000, $2000   ; never accessed in recorded play
