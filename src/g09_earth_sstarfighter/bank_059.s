; Earth'sstarfighter -- bank $059, file $0B2000-$0B3FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 160, untouched 8032
.segment "BANK_059"

; data region $0B2000-$0B2000 (unused): bank 059: a lone $EA at the start of a bank that is otherwise $00, as at $08E000; nothing refers to it. Not a picture
    .incbin "baserom.bin", $0B2000, $2000   ; 1% drawn as graphics
