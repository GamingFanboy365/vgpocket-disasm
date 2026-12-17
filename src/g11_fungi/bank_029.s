; Fungi -- bank $029, file $052000-$053FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_029"

; data region $052000-$052000 (unused): bank 029 $8000: bank ID byte ($09, bank 9 in the game's numbering) of a bank that is otherwise $00 to its end; no LDA #$09 / STA Addr8000Bank maps it and nothing reads it
    .incbin "baserom.bin", $052000, $2000   ; never accessed in recorded play
