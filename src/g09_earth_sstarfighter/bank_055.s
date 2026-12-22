; Earth'sstarfighter -- bank $055, file $0AA000-$0ABFFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 384, untouched 7808
.segment "BANK_055"

; data region $0AA000-$0AA000 (unused): bank 055: a lone $EA at the start of a bank that is otherwise $00, as at $08E000; nothing refers to it. Not a picture
    .incbin "baserom.bin", $0AA000, $2000   ; 4% drawn as graphics
