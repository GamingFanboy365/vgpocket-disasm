; Paddle Ball -- bank $0D3, file $1A6000-$1A7FFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_0D3"

; data region $1A6000-$1A6000 (unused): bank 0D3 $8000: bank ID byte ($03, bank 3 in the game's numbering); nothing reads it
    .incbin "baserom.bin", $1A6000, $2000   ; never accessed in recorded play
