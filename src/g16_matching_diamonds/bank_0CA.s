; Matching Diamonds -- bank $0CA, file $194000-$195FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_0CA"

; data region $194000-$194000 (unused): bank 0CA $8000: bank ID byte ($0A, bank 10 in the game's numbering) of a bank that is otherwise $00 to its end; no LDA #$0A / STA Addr8000Bank maps it and nothing reads it
    .incbin "baserom.bin", $194000, $2000   ; never accessed in recorded play
