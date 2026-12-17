; Earth'sstarfighter -- bank $049, file $092000-$093FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_049"

; data region $092000-$092000 (other): lone $EA at $8000 of the empty bank 049 (rest of the bank is $00 padding); no code maps bank 049 or reads it (CDL unread)
    .incbin "baserom.bin", $092000, $2000   ; never accessed in recorded play
