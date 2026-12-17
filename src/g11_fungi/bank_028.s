; Fungi -- bank $028, file $050000-$051FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_028"

; data region $050000-$050000 (unused): bank 028 $8000: bank ID byte ($08, bank 8 in the game's numbering) of a bank that is otherwise $00 to its end; no LDA #$08 / STA Addr8000Bank maps it and nothing reads it
    .incbin "baserom.bin", $050000, $2000   ; never accessed in recorded play
