; Smart Monkey -- bank $0E7, file $1CE000-$1CFFFF, CPU $8000-$9FFF
; code 0 bytes, CPU data 0, graphics 0, untouched 8192
.segment "BANK_0E7"

; data region $1CE000-$1CE000 (unused): bank 0E7 $8000: bank ID byte ($07, see $1C2000); nothing reads it
    .incbin "baserom.bin", $1CE000, $2000   ; never accessed in recorded play
