; Matching Diamonds -- bank $0CB, file $196000-$197FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_0CB"

; data region $196000-$196000 (unused): bank 0CB $8000: bank ID byte ($0B, bank 11 in the game's numbering) of a bank that is otherwise $00 to its end; no LDA #$0B / STA Addr8000Bank maps it and nothing reads it
    .incbin "baserom.bin", $196000, $2000   ; never accessed in recorded play
