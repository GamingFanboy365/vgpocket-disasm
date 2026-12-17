; Fungi -- bank $027, file $04E000-$04FFFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_027"

; data region $04E000-$04E000 (unused): bank 027 $8000: bank ID byte ($07, bank 7 in the game's numbering) of a bank that is otherwise $00 to its end; no LDA #$07 / STA Addr8000Bank maps it and nothing reads it
    .incbin "baserom.bin", $04E000, $2000   ; never accessed in recorded play
